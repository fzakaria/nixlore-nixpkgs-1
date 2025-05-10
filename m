From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] premake3: drop
Date: Sat, 10 May 2025 13:47:22 +0000
Message-ID: <405896.patch.89d314dfbdac@nixpkgs.nixlore.dev>
In-Reply-To: <405896@nixpkgs.nixlore.dev>
References: <405896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405896/commits/89d314dfbdaca17c5ba2aed10c389ffb9cef6b40
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code from this version is from 2008. We also package premake version 4 and 5. There's nothing that depends on premake3. :wave:
---
 pkgs/development/tools/misc/premake/3.nix | 33 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/premake/3.nix

diff --git a/pkgs/development/tools/misc/premake/3.nix b/pkgs/development/tools/misc/premake/3.nix
deleted file mode 100644
index 7eabdae30648..000000000000
--- a/pkgs/development/tools/misc/premake/3.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  unzip,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "premake";
-  version = "3.7";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/sourceforge/premake/premake-src-${version}.zip";
-    sha256 = "b59841a519e75d5b6566848a2c5be2f91455bf0cc6ae4d688fcbd4c40db934d5";
-  };
-
-  nativeBuildInputs = [ unzip ];
-
-  installPhase = ''
-    install -Dm755 bin/premake $out/bin/premake
-  '';
-
-  premake_cmd = "premake";
-  setupHook = ./setup-hook.sh;
-
-  meta = {
-    homepage = "https://premake.github.io/";
-    description = "Simple build configuration and project generation tool using lua";
-    mainProgram = "premake";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6c275304bfee..96f140cbb1bf 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1522,6 +1522,7 @@ mapAliases {
   pocket-updater-utility = pupdate; # Added 2024-01-25
   poppler_utils = poppler-utils; # Added 2025-02-27
   powerline-rs = throw "'powerline-rs' has been removed due to lack of upstream maintenance"; # Added 2025-01-26
+  premake3 = throw "'premake3' has been removed since it is unmaintained. Consider using 'premake' instead"; # Added 2025-05-10
   prismlauncher-qt5 = throw "'prismlauncher-qt5' has been removed from nixpkgs. Please use 'prismlauncher'"; # Added 2024-04-20
   prismlauncher-qt5-unwrapped = throw "'prismlauncher-qt5-unwrapped' has been removed from nixpkgs. Please use 'prismlauncher-unwrapped'"; # Added 2024-04-20
   probe-rs = probe-rs-tools; # Added 2024-05-23
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87e8e3032f93..b36a8a52b50d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7578,8 +7578,6 @@ with pkgs;
 
   pyprof2calltree = with python3Packages; toPythonApplication pyprof2calltree;
 
-  premake3 = callPackage ../development/tools/misc/premake/3.nix { };
-
   premake4 = callPackage ../development/tools/misc/premake { };
 
   premake5 = callPackage ../development/tools/misc/premake/5.nix { };
