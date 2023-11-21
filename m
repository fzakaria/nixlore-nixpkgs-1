From: "deadendpl" <123810408+deadendpl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] Delete pkgs/tools/misc/cp-p directory
Date: Tue, 21 Nov 2023 17:30:38 +0000
Message-ID: <269005.patch.e10120d1d6db@nixpkgs.nixlore.dev>
In-Reply-To: <269005@nixpkgs.nixlore.dev>
References: <269005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269005/commits/e10120d1d6dbcd408cf9777e2d936dc5b6be0076
X-GitHub-Login: deadendpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cp-p/default.nix | 31 -------------------------------
 1 file changed, 31 deletions(-)
 delete mode 100644 pkgs/tools/misc/cp-p/default.nix

diff --git a/pkgs/tools/misc/cp-p/default.nix b/pkgs/tools/misc/cp-p/default.nix
deleted file mode 100644
index 5e059b91a33f..000000000000
--- a/pkgs/tools/misc/cp-p/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub }:
-
-stdenv.mkDerivation {
-  pname = "cp-p";
-  version = "unstable-2022-08-07";
-
-  src = fetchFromGitHub {
-    owner = "Naheel-Azawy";
-    repo = "cp-p";
-    rev = "2e97ba534a5892c47a0317a038b19bcda221e5e6";
-    sha256 = "1ki8bp33d9xf4jinr0isvkxq3i86xi1kkv2f5x54as6i0yz9w7iq";
-  };
-  
-  # this cancels automatic make
-  dontBuild = true;
-  
-  installPhase = ''
-    mkdir -p $out/bin
-    cp cp-p mv-p $out/bin/
-  '';
-
-  meta = {
-    homepage = "https://github.com/Naheel-Azawy/cp-p";
-    description = "cp (and mv), with progress";
-    license = with lib.licenses; [ gpl3Only ];
-    maintainers = with lib.maintainers; [ ];
-    platforms = lib.platforms.all;
-   }; 
-}
