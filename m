From: "Alexander Foremny" <aforemny@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plowshare: remove
Date: Thu, 02 May 2024 14:27:16 +0000
Message-ID: <308538.patch.ce4cf7f5d0a9@nixpkgs.nixlore.dev>
In-Reply-To: <308538@nixpkgs.nixlore.dev>
References: <308538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308538/commits/ce4cf7f5d0a963aa1f087210ee4efe0226d6200e
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/plowshare/default.nix | 35 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 2 files changed, 37 deletions(-)
 delete mode 100644 pkgs/tools/misc/plowshare/default.nix

diff --git a/pkgs/tools/misc/plowshare/default.nix b/pkgs/tools/misc/plowshare/default.nix
deleted file mode 100644
index 4a87e5787bd2..000000000000
--- a/pkgs/tools/misc/plowshare/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, curl, recode, spidermonkey_102 }:
-
-stdenv.mkDerivation rec {
-
-  pname = "plowshare";
-  version = "2.1.7";
-
-  src = fetchFromGitHub {
-    owner = "mcrapet";
-    repo = "plowshare";
-    rev = "v${version}";
-    sha256 = "1p8s60dlzaldp006yj710s371aan915asyjhd99188vrj4jj1x79";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    make PREFIX="$out" install
-
-    for fn in plow{del,down,list,mod,probe,up}; do
-      wrapProgram "$out/bin/$fn" --prefix PATH : "${lib.makeBinPath [ curl recode spidermonkey_102 ]}"
-    done
-  '';
-
-  meta = {
-    description = ''
-      A command-line download/upload tool for popular file sharing websites
-    '';
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ aforemny ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e06b90d40bf..485dea868d4c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11981,8 +11981,6 @@ with pkgs;
 
   plotutils = callPackage ../tools/graphics/plotutils { };
 
-  plowshare = callPackage ../tools/misc/plowshare { };
-
   pmenu = callPackage ../tools/X11/pmenu { };
 
   pngcheck = callPackage ../tools/graphics/pngcheck { };
