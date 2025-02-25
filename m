From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] vtk_9_2: init at 9.2.6
Date: Tue, 25 Feb 2025 18:36:03 +0000
Message-ID: <385080.patch.c6bc140c8b54@nixpkgs.nixlore.dev>
In-Reply-To: <385080@nixpkgs.nixlore.dev>
References: <385080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385080/commits/c6bc140c8b541e87e857a3c40ef5aff12e9cd02a
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vtk/9.2.x.nix | 5 +++++
 pkgs/top-level/all-packages.nix          | 4 +++-
 pkgs/top-level/python-packages.nix       | 2 +-
 3 files changed, 9 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/vtk/9.2.x.nix

diff --git a/pkgs/development/libraries/vtk/9.2.x.nix b/pkgs/development/libraries/vtk/9.2.x.nix
new file mode 100644
index 000000000000..3734c20f0e05
--- /dev/null
+++ b/pkgs/development/libraries/vtk/9.2.x.nix
@@ -0,0 +1,5 @@
+import ./generic.nix {
+  majorVersion = "9.2";
+  minorVersion = "6";
+  sourceSha256 = "sha256-BvyNScTlb0mMQPyzilY+2NTsMTWNAQHomI8LtNU53RI=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e79fba3425e..cf6ebb8818bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11268,7 +11268,9 @@ with pkgs;
     wine = wineWowPackages.staging;
   };
 
-  vtk_9 = libsForQt5.callPackage ../development/libraries/vtk/9.x.nix {
+  vtk_9 = libsForQt5.callPackage ../development/libraries/vtk/9.x.nix { };
+
+  vtk_9_2 = libsForQt5.callPackage ../development/libraries/vtk/9.2.x.nix {
     stdenv = if stdenv.cc.isClang then llvmPackages_17.stdenv else stdenv;
   };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 54cd2320cbc1..02cd6a299be0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18662,7 +18662,7 @@ self: super: with self; {
   vtjp = callPackage ../development/python-modules/vtjp { };
 
   vtk = toPythonModule (
-    pkgs.vtk_9.override {
+    pkgs.vtk.override {
       inherit python;
       enablePython = true;
     }
