From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] substituteAll: move to by-name
Date: Tue, 02 Apr 2024 17:18:20 +0000
Message-ID: <301002.patch.f7110f4567e2@nixpkgs.nixlore.dev>
In-Reply-To: <301002@nixpkgs.nixlore.dev>
References: <301002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301002/commits/f7110f4567e22ed0519f682e9a7166de4217b28a
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../substitute/substitute-all.nix             | 12 ------------
 .../substitute/substitute-all.sh              | 19 -------------------
 pkgs/by-name/su/substituteAll/package.nix     | 12 ++++++++++++
 .../su/substituteAll/substitute-all.sh        | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 5 files changed, 31 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/build-support/substitute/substitute-all.nix
 delete mode 100644 pkgs/build-support/substitute/substitute-all.sh
 create mode 100644 pkgs/by-name/su/substituteAll/package.nix
 create mode 100644 pkgs/by-name/su/substituteAll/substitute-all.sh

diff --git a/pkgs/build-support/substitute/substitute-all.nix b/pkgs/build-support/substitute/substitute-all.nix
deleted file mode 100644
index 57b160bbe901..000000000000
--- a/pkgs/build-support/substitute/substitute-all.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ stdenvNoCC }:
-
-args:
-
-# see the substituteAll in the nixpkgs documentation for usage and constaints
-stdenvNoCC.mkDerivation ({
-  name = if args ? name then args.name else baseNameOf (toString args.src);
-  builder = ./substitute-all.sh;
-  inherit (args) src;
-  preferLocalBuild = true;
-  allowSubstitutes = false;
-} // args)
diff --git a/pkgs/build-support/substitute/substitute-all.sh b/pkgs/build-support/substitute/substitute-all.sh
deleted file mode 100644
index ec220481fcc0..000000000000
--- a/pkgs/build-support/substitute/substitute-all.sh
+++ /dev/null
@@ -1,19 +0,0 @@
-source $stdenv/setup
-
-eval "$preInstall"
-
-args=
-
-target=$out
-if test -n "$dir"; then
-    target=$out/$dir/$name
-    mkdir -p $out/$dir
-fi
-
-substituteAll $src $target
-
-if test -n "$isExecutable"; then
-    chmod +x $target
-fi
-
-eval "$postInstall"
diff --git a/pkgs/by-name/su/substituteAll/package.nix b/pkgs/by-name/su/substituteAll/package.nix
new file mode 100644
index 000000000000..57b160bbe901
--- /dev/null
+++ b/pkgs/by-name/su/substituteAll/package.nix
@@ -0,0 +1,12 @@
+{ stdenvNoCC }:
+
+args:
+
+# see the substituteAll in the nixpkgs documentation for usage and constaints
+stdenvNoCC.mkDerivation ({
+  name = if args ? name then args.name else baseNameOf (toString args.src);
+  builder = ./substitute-all.sh;
+  inherit (args) src;
+  preferLocalBuild = true;
+  allowSubstitutes = false;
+} // args)
diff --git a/pkgs/by-name/su/substituteAll/substitute-all.sh b/pkgs/by-name/su/substituteAll/substitute-all.sh
new file mode 100644
index 000000000000..ec220481fcc0
--- /dev/null
+++ b/pkgs/by-name/su/substituteAll/substitute-all.sh
@@ -0,0 +1,19 @@
+source $stdenv/setup
+
+eval "$preInstall"
+
+args=
+
+target=$out
+if test -n "$dir"; then
+    target=$out/$dir/$name
+    mkdir -p $out/$dir
+fi
+
+substituteAll $src $target
+
+if test -n "$isExecutable"; then
+    chmod +x $target
+fi
+
+eval "$postInstall"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 36f785271db9..2576a229bbfa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1373,8 +1373,6 @@ with pkgs;
 
   subnetcalc = callPackage ../tools/networking/subnetcalc { };
 
-  substituteAll = callPackage ../build-support/substitute/substitute-all.nix { };
-
   substituteAllFiles = callPackage ../build-support/substitute-files/substitute-all-files.nix { };
 
   replaceDependency = callPackage ../build-support/replace-dependency.nix { };
