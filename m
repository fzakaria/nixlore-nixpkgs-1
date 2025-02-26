From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_fixup!_oculante:_0.9.1_=E2=86=92_0.9.2?=
Date: Wed, 26 Feb 2025 15:04:04 +0000
Message-ID: <385273.patch.0e6e0849906b@nixpkgs.nixlore.dev>
In-Reply-To: <385273@nixpkgs.nixlore.dev>
References: <385273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385273/commits/0e6e0849906b9ab9fa594b90bf14e4d72c19f4b1
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oculante/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/oc/oculante/package.nix b/pkgs/by-name/oc/oculante/package.nix
index 2ee4cb7de621..332329aac083 100644
--- a/pkgs/by-name/oc/oculante/package.nix
+++ b/pkgs/by-name/oc/oculante/package.nix
@@ -62,14 +62,11 @@ rustPlatform.buildRustPackage rec {
       darwin.libobjc
     ];
 
-  preBuild = ''
-    export HOME="$(mktemp -d)"
-  '';
-
   checkFlags = [
     "--skip=bench"
     "--skip=tests::net" # requires network access
     "--skip=tests::flathub"
+    "--skip=thumbnails::test_thumbs" # broken as of v0.9.2
   ];
 
   postInstall = ''
