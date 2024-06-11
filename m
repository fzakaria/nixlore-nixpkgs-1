From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] efibootmgr: migrate to by-name
Date: Tue, 11 Jun 2024 23:19:10 +0000
Message-ID: <319159.patch.8ecf26b45ab9@nixpkgs.nixlore.dev>
In-Reply-To: <319159@nixpkgs.nixlore.dev>
References: <319159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319159/commits/8ecf26b45ab9f63f7d9c67c743abab29bd4ec129
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ef/efibootmgr/package.nix   | 32 ++++++++++++++++++++++++
 pkgs/tools/system/efibootmgr/default.nix | 32 ------------------------
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/ef/efibootmgr/package.nix
 delete mode 100644 pkgs/tools/system/efibootmgr/default.nix

diff --git a/pkgs/by-name/ef/efibootmgr/package.nix b/pkgs/by-name/ef/efibootmgr/package.nix
new file mode 100644
index 000000000000..adc33c782a01
--- /dev/null
+++ b/pkgs/by-name/ef/efibootmgr/package.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, fetchFromGitHub, pkg-config, efivar, popt }:
+
+stdenv.mkDerivation rec {
+  pname = "efibootmgr";
+  version = "18";
+
+  src = fetchFromGitHub {
+    owner = "rhboot";
+    repo = "efibootmgr";
+    rev = version;
+    hash = "sha256-DYYQGALEn2+mRHgqCJsA7OQCF7xirIgQlWexZ9uoKcg=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ efivar popt ];
+
+  makeFlags = [
+    "EFIDIR=nixos"
+    "PKG_CONFIG=${stdenv.cc.targetPrefix}pkg-config"
+  ];
+
+  installFlags = [ "prefix=$(out)" ];
+
+  meta = with lib; {
+    description = "Linux user-space application to modify the Intel Extensible Firmware Interface (EFI) Boot Manager";
+    homepage = "https://github.com/rhboot/efibootmgr";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/system/efibootmgr/default.nix b/pkgs/tools/system/efibootmgr/default.nix
deleted file mode 100644
index adc33c782a01..000000000000
--- a/pkgs/tools/system/efibootmgr/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, efivar, popt }:
-
-stdenv.mkDerivation rec {
-  pname = "efibootmgr";
-  version = "18";
-
-  src = fetchFromGitHub {
-    owner = "rhboot";
-    repo = "efibootmgr";
-    rev = version;
-    hash = "sha256-DYYQGALEn2+mRHgqCJsA7OQCF7xirIgQlWexZ9uoKcg=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ efivar popt ];
-
-  makeFlags = [
-    "EFIDIR=nixos"
-    "PKG_CONFIG=${stdenv.cc.targetPrefix}pkg-config"
-  ];
-
-  installFlags = [ "prefix=$(out)" ];
-
-  meta = with lib; {
-    description = "Linux user-space application to modify the Intel Extensible Firmware Interface (EFI) Boot Manager";
-    homepage = "https://github.com/rhboot/efibootmgr";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a425eafd46c3..ca6624ddfa71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7686,8 +7686,6 @@ with pkgs;
 
   emscriptenStdenv = stdenv // { mkDerivation = buildEmscriptenPackage; };
 
-  efibootmgr = callPackage ../tools/system/efibootmgr { };
-
   efivar = callPackage ../tools/system/efivar { };
 
   eget = callPackage ../tools/misc/eget { };
