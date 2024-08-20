From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tokei: 13.0.0-alpha.1 -> 13.0.0-alpha.5
Date: Tue, 20 Aug 2024 17:46:52 +0000
Message-ID: <336118.patch.e7e3d18a8da4@nixpkgs.nixlore.dev>
In-Reply-To: <336118@nixpkgs.nixlore.dev>
References: <336118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336118/commits/e7e3d18a8da4f4e1a1a840dd21a30d1490f9ab2a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tokei/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tokei/package.nix b/pkgs/by-name/to/tokei/package.nix
index 06b37207b833..c7202616a84b 100644
--- a/pkgs/by-name/to/tokei/package.nix
+++ b/pkgs/by-name/to/tokei/package.nix
@@ -6,20 +6,22 @@
   libiconv,
   darwin,
   zlib,
+  testers,
+  tokei,
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "tokei";
-  version = "13.0.0-alpha.1";
+  version = "13.0.0-alpha.5";
 
   src = fetchFromGitHub {
     owner = "XAMPPRocky";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-oKgTBfwOAP4fJzgN8NBR0KcuVD0caa9Qf3dkCb0zUR8=";
+    sha256 = "sha256-o5MIwDw8/y9k+FSmSVjFHAeJ/g2F3chPrF7HhkEzCIw=";
   };
 
-  cargoHash = "sha256-NE6hw6rgSDOsmSD6JpOfBLgGKGPfPmHjpMIsqLOkH7M=";
+  cargoHash = "sha256-rEAvn8ecTrFtU2bo0vpt5BELOriqhzB8AtFmhe5gr74=";
 
   buildInputs = lib.optionals stdenv.isDarwin [
     libiconv
@@ -31,6 +33,10 @@ rustPlatform.buildRustPackage rec {
   # enable all output formats
   buildFeatures = [ "all" ];
 
+  passthru.tests = {
+    version = testers.testVersion { package = tokei; };
+  };
+
   meta = with lib; {
     description = "Program that allows you to count your code, quickly";
     longDescription = ''
