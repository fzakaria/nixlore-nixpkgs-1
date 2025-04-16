From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdiff3: 1.11.5 -> 1.12.2
Date: Wed, 16 Apr 2025 09:30:22 +0000
Message-ID: <399150.patch.6a8e1f9e0c8e@nixpkgs.nixlore.dev>
In-Reply-To: <399150@nixpkgs.nixlore.dev>
References: <399150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399150/commits/6a8e1f9e0c8e0580e36f5522b9bf5ca393262cc8
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kdiff3/package.nix | 50 +++++++++++++++++++++++++++
 pkgs/tools/text/kdiff3/default.nix | 54 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 --
 3 files changed, 50 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/kd/kdiff3/package.nix
 delete mode 100644 pkgs/tools/text/kdiff3/default.nix

diff --git a/pkgs/by-name/kd/kdiff3/package.nix b/pkgs/by-name/kd/kdiff3/package.nix
new file mode 100644
index 000000000000..30ddc904204c
--- /dev/null
+++ b/pkgs/by-name/kd/kdiff3/package.nix
@@ -0,0 +1,50 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  extra-cmake-modules,
+  boost,
+  kdePackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kdiff3";
+  version = "1.12.2";
+
+  src = fetchurl {
+    url = "mirror://kde/stable/kdiff3/kdiff3-${finalAttrs.version}.tar.xz";
+    hash = "sha256-MaN8vPnUIHintIRdQqwaAzp9cjKlq66qAo9kJbufpDk=";
+  };
+
+  nativeBuildInputs = [
+    extra-cmake-modules
+    kdePackages.kdoctools
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = with kdePackages; [
+    qtbase
+    boost
+    kconfig
+    kcrash
+    kparts
+    kiconthemes
+  ];
+
+  cmakeFlags = [ "-Wno-dev" ];
+
+  env.LANG = "C.UTF-8";
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    ln -s "$out/Applications/KDE/kdiff3.app/Contents/MacOS" "$out/bin"
+  '';
+
+  meta = with lib; {
+    description = "Compares and merges 2 or 3 files or directories";
+    mainProgram = "kdiff3";
+    homepage = "https://invent.kde.org/sdk/kdiff3";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ peterhoeg ];
+    inherit (kdePackages.qtbase.meta) platforms;
+  };
+})
diff --git a/pkgs/tools/text/kdiff3/default.nix b/pkgs/tools/text/kdiff3/default.nix
deleted file mode 100644
index aeb8b5f9c32d..000000000000
--- a/pkgs/tools/text/kdiff3/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  extra-cmake-modules,
-  kdoctools,
-  wrapQtAppsHook,
-  boost,
-  kcrash,
-  kconfig,
-  kinit,
-  kparts,
-  kiconthemes,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "kdiff3";
-  version = "1.11.5";
-
-  src = fetchurl {
-    url = "mirror://kde/stable/kdiff3/kdiff3-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Qg8Ys7lolpigXhAvikFxkEkHTaaPlslL4Y0bgpfutUU=";
-  };
-
-  nativeBuildInputs = [
-    extra-cmake-modules
-    kdoctools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    boost
-    kconfig
-    kcrash
-    kinit
-    kparts
-    kiconthemes
-  ];
-
-  cmakeFlags = [ "-Wno-dev" ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    ln -s "$out/Applications/KDE/kdiff3.app/Contents/MacOS" "$out/bin"
-  '';
-
-  meta = with lib; {
-    description = "Compares and merges 2 or 3 files or directories";
-    mainProgram = "kdiff3";
-    homepage = "https://invent.kde.org/sdk/kdiff3";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ peterhoeg ];
-    platforms = with platforms; linux ++ darwin;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 729df4dba04c..01babb4544c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4061,8 +4061,6 @@ with pkgs;
 
   kronometer = libsForQt5.callPackage ../tools/misc/kronometer { };
 
-  kdiff3 = libsForQt5.callPackage ../tools/text/kdiff3 { };
-
   kwalletcli = libsForQt5.callPackage ../tools/security/kwalletcli { };
 
   peruse = libsForQt5.callPackage ../tools/misc/peruse { };
