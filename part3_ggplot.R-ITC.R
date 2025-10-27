# ----------------------------
# Load necessary libraries
# ----------------------------
library(readr)
library(ggplot2)

# ----------------------------
# Load your CSV file
# ----------------------------
# A window will open; select your cleaned_dataset.csv
mydata <- read_csv(file.choose())

# Check the first few rows and column names
head(mydata)
colnames(mydata)

# ----------------------------
# Plots
# ----------------------------

# 1. Bar Plot: Sport
ggplot(mydata, aes(x = Sport)) +
  geom_bar(fill = "lightblue", color = "black") +
  ggtitle("Number of Students by Sport")

# 2. Histogram: Age
ggplot(mydata, aes(x = Age)) +
  geom_histogram(binwidth = 5, fill = "orange", color = "black") +
  ggtitle("Age Distribution")

# 3. Scatter Plot: Age vs Height
ggplot(mydata, aes(x = Age, y = `Height "CM"`)) +
  geom_point(color = "blue", size = 3) +
  ggtitle("Age vs Height")

# 4. Bar Plot: Level of Satisfaction
ggplot(mydata, aes(x = `Level of Satisfaction`)) +
  geom_bar(fill = "green", color = "black") +
  ggtitle("Level of Satisfaction")
