From: "melvyn2" <melvyn2@brcok.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xdis: backport new python magics from upstream
Date: Fri, 31 May 2024 17:15:50 +0000
Message-ID: <316214.patch.ed8c2d6c1e78@nixpkgs.nixlore.dev>
In-Reply-To: <316214@nixpkgs.nixlore.dev>
References: <316214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316214/commits/ed8c2d6c1e78b2a7ba62fcf14ad37fc190e3403b
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xdis/default.nix           |  2 +
 .../python-modules/xdis/update-magics.patch   | 47 +++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/xdis/update-magics.patch

diff --git a/pkgs/development/python-modules/xdis/default.nix b/pkgs/development/python-modules/xdis/default.nix
index ebbad75f8408..41c2cd60eb18 100644
--- a/pkgs/development/python-modules/xdis/default.nix
+++ b/pkgs/development/python-modules/xdis/default.nix
@@ -22,6 +22,8 @@ buildPythonPackage rec {
     hash = "sha256-KgKTO99T2/be1sBs5rY3Oy7/Yl9WGgdG3hqqkZ7D7ZY=";
   };
 
+  patches = [ ./update-magics.patch ];
+
   propagatedBuildInputs = [
     click
     six
diff --git a/pkgs/development/python-modules/xdis/update-magics.patch b/pkgs/development/python-modules/xdis/update-magics.patch
new file mode 100644
index 000000000000..4f3ee0be51cd
--- /dev/null
+++ b/pkgs/development/python-modules/xdis/update-magics.patch
@@ -0,0 +1,47 @@
+diff --git a/xdis/magics.py b/xdis/magics.py
+index 7be4d96..829577f 100755
+--- a/xdis/magics.py
++++ b/xdis/magics.py
+@@ -487,7 +487,7 @@ add_canonic_versions(
+ add_canonic_versions("3.8.0alpha0 3.8.0alpha3 3.8.0a0", "3.8.0a3+")
+ add_canonic_versions(
+     "3.8b4 3.8.0candidate1 3.8 3.8.0 3.8.1 3.8.2 3.8.3 3.8.4 3.8.5 3.8.6 3.8.7 3.8.8 "
+-    "3.8.9 3.8.10 3.8.11 3.8.12 3.8.13 3.8.14 3.8.15 3.8.16 3.8.17 3.8.18 ",
++    "3.8.9 3.8.10 3.8.11 3.8.12 3.8.13 3.8.14 3.8.15 3.8.16 3.8.17 3.8.18 3.8.19",
+     "3.8.0rc1+",
+ )
+ add_canonic_versions(
+@@ -495,27 +495,29 @@ add_canonic_versions(
+ )
+ add_canonic_versions(
+     "3.9 3.9.0 3.9.1 3.9.2 3.9.3 3.9.4 3.9.5 3.9.6 3.9.7 3.9.8 3.9.9 3.9.10 3.9.11 "
+-    "3.9.12 3.9.13 3.9.14 3.9.14 3.9.15 3.9.16 3.9.10pypy 3.9.11pypy 3.9.12pypy "
++    "3.9.12 3.9.13 3.9.14 3.9.14 3.9.15 3.9.16 3.9.17 3.9.18 3.9.19 3.9.10pypy 3.9.11pypy 3.9.12pypy "
+     "3.9.15pypy 3.9.16pypy 3.9.0b5+ 3.9.17 3.9.18",
+     "3.9.0beta5",
+ )
+ 
+ add_canonic_versions(
+     "3.10 3.10.0 3.10.1 3.10.2 3.10.3 3.10.4 3.10.5 3.10.6 3.10.7 3.10.8 3.10.9 "
+-    "3.10.10 3.10.11 3.10.12 3.10.13",
++    "3.10.10 3.10.11 3.10.12 3.10.13 3.10.14",
+     "3.10.0rc2",
+ )
+ 
+ add_canonic_versions(
+-    "3.11 3.11.0 3.11.1 3.11.2 3.11.3 3.11.4 3.11.5 3.11.6 3.11.7 3.11.8",
++    "3.11 3.11.0 3.11.1 3.11.2 3.11.3 3.11.4 3.11.5 3.11.6 3.11.7 3.11.8 3.11.9",
+     "3.11a7e",
+ )
+ 
+ add_canonic_versions(
+-    "3.12 3.12.0 3.12.1 3.12.2",
++    "3.12 3.12.0 3.12.1 3.12.2 3.12.3 ",
+     "3.12.0rc2",
+ )
+ 
++add_canonic_versions("3.10.13Graal", "3.10.8Graal")
++
+ # The canonic version for a canonic version is itself
+ for v in versions.values():
+     canonic_python_version[v] = v
