From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make(Binary)Wrapper: record created wrappers
Date: Sun, 26 May 2024 20:17:24 +0000
Message-ID: <314937.patch.3dd090a0631e@nixpkgs.nixlore.dev>
In-Reply-To: <314937@nixpkgs.nixlore.dev>
References: <314937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314937/commits/3dd090a0631e5b75897cdc21983a40c897c978ef
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Write a machine-readable list of wrappers (each line is a
`$wrapper:$original` pair) to ${!outputBin}/nix-support/wrappers.

A wrapper -> original mapping makes it easier to see through wrappers,
especially binary wrappers, to the original executable.

One case where this helps is when you need to perform analysis on the
actual executables and associate that analysis with exec wrappers.

Closes #173289.
---
 .../make-binary-wrapper.sh                    | 27 +++++++++++++++++++
 .../build-support/setup-hooks/make-wrapper.sh | 27 +++++++++++++++++++
 2 files changed, 54 insertions(+)

diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh
index 3948342a36fc..6e354b41d036 100644
--- a/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh
@@ -53,6 +53,33 @@ makeBinaryWrapper() {
         -Os \
         -x c \
         -o "$wrapper" -
+
+    recordWrapperLore "$wrapper" "$original"
+}
+
+findWrapperOutputRoot(){
+    local wrapper="$1"
+
+    for output in $(getAllOutputNames); do
+        if [[ "$wrapper" == "${!output}"* ]]; then
+            echo "${!output}"
+            return
+        fi
+    done
+    die "Wrapper path '$wrapper' not within any output"
+}
+
+# document this wrapper in a machine-readable format
+recordWrapperLore(){
+    local wrapper="$1"
+    local original="$2"
+    local ideal_output="$(findWrapperOutputRoot "$wrapper")"
+
+    if [[ ! -d "$ideal_output/nix-support" ]]; then
+        mkdir -p "$ideal_output/nix-support"
+    fi
+
+    echo "$wrapper:$original" >> "$ideal_output/nix-support/wrappers"
 }
 
 # Syntax: wrapProgram <PROGRAM> <MAKE-WRAPPER FLAGS...>
diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index cba158bd31ea..811d9aca2ed4 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -190,6 +190,33 @@ makeShellWrapper() {
          "${flagsBefore-}" '"$@"' "${flagsAfter-}" >> "$wrapper"
 
     chmod +x "$wrapper"
+
+    recordWrapperLore "$wrapper" "$original"
+}
+
+findWrapperOutputRoot(){
+    local wrapper="$1"
+
+    for output in $(getAllOutputNames); do
+        if [[ "$wrapper" == "${!output}"* ]]; then
+            echo "${!output}"
+            return
+        fi
+    done
+    die "Wrapper path '$wrapper' not within any output"
+}
+
+# document this wrapper in a machine-readable format
+recordWrapperLore(){
+    local wrapper="$1"
+    local original="$2"
+    local ideal_output="$(findWrapperOutputRoot "$wrapper")"
+
+    if [[ ! -d "$ideal_output/nix-support" ]]; then
+        mkdir -p "$ideal_output/nix-support"
+    fi
+
+    echo "$wrapper:$original" >> "$ideal_output/nix-support/wrappers"
 }
 
 addSuffix() {
