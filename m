From: "Daniel Sidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Apply suggestions from code review
Date: Fri, 15 Mar 2024 16:16:53 +0000
Message-ID: <296186.patch.d784fc138dd3@nixpkgs.nixlore.dev>
In-Reply-To: <296186@nixpkgs.nixlore.dev>
References: <296186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296186/commits/d784fc138dd3441e13bcf81a8ed710643ea80040
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 56 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index ab5900eed34e..de5968b95348 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -579,6 +579,16 @@ rec {
     Collect each attribute named `attr` from a list of attribute
     sets.  Sets that don't contain the named attribute are ignored.
 
+    # Inputs
+
+    `attr`
+
+    : The attribute name to get out of the sets.
+
+    `list`
+
+    : The list of attribute sets to go through
+
     # Type
 
     ```
@@ -943,6 +953,16 @@ rec {
   /**
     Apply a function to each element in an attribute set, creating a new attribute set.
 
+    # Inputs
+
+    `f`
+
+    : A function that takes an attribute name and its value, and returns the new value for the attribute.
+
+    `attrset`
+
+    : The attribute set to iterate through.
+
     # Type
 
     ```
@@ -1061,6 +1081,12 @@ rec {
     This is because the `listToAttrs` removes duplicate names and doesn't preserve the order of the list.
     :::
 
+    # Inputs
+
+    `set`
+
+    : The attribute set to deconstruct.
+
     # Type
 
     ```
@@ -1742,6 +1768,12 @@ rec {
     Get a package's `bin` output.
     If the output does not exist, fallback to `.out` and then to the default.
 
+    # Inputs
+
+    `pkg`
+
+    : The package whose `bin` output will be retrieved.
+
     # Type
 
     ```
@@ -1766,6 +1798,12 @@ rec {
     Get a package's `lib` output.
     If the output does not exist, fallback to `.out` and then to the default.
 
+    # Inputs
+
+    `pkg`
+
+    : The package whose `lib` output will be retrieved.
+
     # Type
 
     ```
@@ -1790,6 +1828,12 @@ rec {
     Get a package's `dev` output.
     If the output does not exist, fallback to `.out` and then to the default.
 
+    # Inputs
+
+    `pkg`
+
+    : The package whose `dev` output will be retrieved.
+
     # Type
 
     ```
@@ -1814,6 +1858,12 @@ rec {
     Get a package's `man` output.
     If the output does not exist, fallback to `.out` and then to the default.
 
+    # Inputs
+
+    `pkg`
+
+    : The package whose `man` output will be retrieved.
+
     # Type
 
     ```
@@ -1836,6 +1886,12 @@ rec {
   /**
     Pick the outputs of packages to place in `buildInputs`
 
+    # Inputs
+
+    `pkgs`
+
+    : List of packages.
+
     # Type
 
     ```
