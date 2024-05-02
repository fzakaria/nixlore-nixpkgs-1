From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] migrate: refactor
Date: Thu, 02 May 2024 10:39:15 +0000
Message-ID: <308490.patch.21c42b3d39ce@nixpkgs.nixlore.dev>
In-Reply-To: <308490@nixpkgs.nixlore.dev>
References: <308490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308490/commits/21c42b3d39cea12839452be335f699277cc9ee30
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/science/biology/migrate/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/science/biology/migrate/default.nix b/pkgs/applications/science/biology/migrate/default.nix
index e9284f62b1ac..7820f177bfb7 100644
--- a/pkgs/applications/science/biology/migrate/default.nix
+++ b/pkgs/applications/science/biology/migrate/default.nix
@@ -1,31 +1,31 @@
 {
   stdenv,
   lib,
-  gccStdenv,
   fetchurl,
   zlib,
   mpi,
 }:
 
-gccStdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "5.0.6";
   pname = "migrate";
 
   src = fetchurl {
-    url = "https://peterbeerli.com/migrate-html5/download_version4/${pname}-${version}.src.tar.gz";
+    url = "https://peterbeerli.com/migrate-html5/download_version4/${finalAttrs.pname}-${finalAttrs.version}.src.tar.gz";
     hash = "sha256-twkoR9L6VPUye12OC0B5w0PxcxyKain6RkhCswLEdwg=";
   };
 
+  sourceRoot = "migrate-${finalAttrs.version}/src";
+
   buildInputs = [
     zlib
     mpi
   ];
-  setSourceRoot = "sourceRoot=$(echo */src)";
+
   buildFlags = [
     "thread"
     "mpis"
   ];
-  preInstall = "mkdir -p $out/man/man1";
 
   meta = with lib; {
     broken = stdenv.isDarwin;
@@ -36,4 +36,4 @@ gccStdenv.mkDerivation rec {
     platforms = platforms.unix;
     mainProgram = "migrate-n";
   };
-}
+})
