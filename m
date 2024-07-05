From: "Luke Worth" <luke.worth@bellroy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] refactor(extract-darwin-app): remove unused undmg
Date: Fri, 05 Jul 2024 01:09:41 +0000
Message-ID: <324701.patch.af991246fab2@nixpkgs.nixlore.dev>
In-Reply-To: <324701@nixpkgs.nixlore.dev>
References: <324701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324701/commits/af991246fab21031008fc927ab7ce41e72410d54
X-GitHub-Login: lrworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/extract-darwin-app/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/extract-darwin-app/default.nix b/pkgs/build-support/extract-darwin-app/default.nix
index f6b274e4a7fd..7c65d951356c 100644
--- a/pkgs/build-support/extract-darwin-app/default.nix
+++ b/pkgs/build-support/extract-darwin-app/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , makeWrapper
-, undmg
 }:
 
 /** A function to make a derivation from a darwin bundle
@@ -34,7 +33,7 @@ stdenv.mkDerivation
   # the unpack phase requires only one folder
 {
   inherit pname version src;
-  nativeBuildInputs = [ makeWrapper undmg ];
+  nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
     appDir="$out/Applications/${appName}.app"
