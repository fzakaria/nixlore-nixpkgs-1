From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] smlnj: remove references to deprecated `darwin.Libsystem` stub
Date: Mon, 21 Apr 2025 00:05:05 +0000
Message-ID: <400424.patch.afcf1c942e0b@nixpkgs.nixlore.dev>
In-Reply-To: <400424@nixpkgs.nixlore.dev>
References: <400424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400424/commits/afcf1c942e0b752b974d060524040128d2f819d4
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That code path is only used for 32‐bit Darwin.
---
 pkgs/development/compilers/smlnj/default.nix | 15 ++++-----------
 pkgs/top-level/all-packages.nix              |  4 +---
 2 files changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/compilers/smlnj/default.nix b/pkgs/development/compilers/smlnj/default.nix
index cbd4168b6024..41c186050e34 100644
--- a/pkgs/development/compilers/smlnj/default.nix
+++ b/pkgs/development/compilers/smlnj/default.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  Libsystem,
 }:
 let
   version = "110.99.7.1";
@@ -62,16 +61,10 @@ stdenv.mkDerivation {
     ./config/unpack $TMP runtime
   '';
 
-  patchPhase =
-    ''
-      sed -i '/^PATH=/d' config/_arch-n-opsys base/runtime/config/gen-posix-names.sh
-      echo SRCARCHIVEURL="file:/$TMP" > config/srcarchiveurl
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      # Locate standard headers like <unistd.h>
-      substituteInPlace base/runtime/config/gen-posix-names.sh \
-        --replace "\$SDK_PATH/usr" "${Libsystem}"
-    '';
+  patchPhase = ''
+    sed -i '/^PATH=/d' config/_arch-n-opsys base/runtime/config/gen-posix-names.sh
+    echo SRCARCHIVEURL="file:/$TMP" > config/srcarchiveurl
+  '';
 
   buildPhase = ''
     ./config/install.sh -default ${arch}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 707126c1a872..3e265c8d15e2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6560,9 +6560,7 @@ with pkgs;
   };
   # smlnjBootstrap should be redundant, now that smlnj works on Darwin natively
   smlnjBootstrap = callPackage ../development/compilers/smlnj/bootstrap.nix { };
-  smlnj = callPackage ../development/compilers/smlnj {
-    inherit (darwin) Libsystem;
-  };
+  smlnj = callPackage ../development/compilers/smlnj { };
 
   sqlx-cli = callPackage ../development/tools/rust/sqlx-cli { };
 
