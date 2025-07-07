From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib25519: use finalAttrs
Date: Mon, 07 Jul 2025 08:21:47 +0000
Message-ID: <423143.patch.4f268199dc00@nixpkgs.nixlore.dev>
In-Reply-To: <423143@nixpkgs.nixlore.dev>
References: <423143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423143/commits/4f268199dc0033dbc4a3f05ce35f5a93794ceb0c
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lib25519/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/lib25519/package.nix b/pkgs/by-name/li/lib25519/package.nix
index a448133ab43e..0cd67b7b9451 100644
--- a/pkgs/by-name/li/lib25519/package.nix
+++ b/pkgs/by-name/li/lib25519/package.nix
@@ -7,14 +7,10 @@
   valgrind,
   librandombytes,
   libcpucycles,
-  lib25519,
 }:
-let
-  version = "20241004";
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "lib25519";
-  inherit version;
+  version = "20241004";
 
   src = fetchzip {
     url = "https://lib25519.cr.yp.to/lib25519-${finalAttrs.version}.tar.gz";
@@ -64,9 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = ./update.sh;
     tests.version = testers.testVersion {
-      package = lib25519;
+      package = finalAttrs.finalPackage;
       command = "lib25519-test | head -n 2 | grep version";
-      version = "lib25519 version ${version}";
+      version = "lib25519 version ${finalAttrs.version}";
     };
   };
 
