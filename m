From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] httping: add passthru.{tests.version,updateScript}
Date: Fri, 29 Mar 2024 22:40:08 +0000
Message-ID: <300106.patch.bc7d0c3ed19d@nixpkgs.nixlore.dev>
In-Reply-To: <300106@nixpkgs.nixlore.dev>
References: <300106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300106/commits/bc7d0c3ed19d226b6d2cb6d3ee5bca504aa208e9
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/httping/default.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/httping/default.nix b/pkgs/tools/networking/httping/default.nix
index 087e002723e5..c6c2c765c459 100644
--- a/pkgs/tools/networking/httping/default.nix
+++ b/pkgs/tools/networking/httping/default.nix
@@ -6,18 +6,20 @@
   lib,
   libintl,
   ncurses,
+  nix-update-script,
   openssl,
   stdenv,
+  testers,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "httping";
   version = "2.9";
 
   src = fetchFromGitHub {
     owner = "folkertvanheusden";
     repo = "HTTPing";
-    rev = "refs/tags/v${version}";
+    rev = "refs/tags/v${finalAttrs.version}";
     hash = "sha256-aExTXXtW03UKMuMjTMx1k/MUpcRMh1PdSPkDGH+Od70=";
   };
 
@@ -47,6 +49,14 @@ stdenv.mkDerivation rec {
     "PREFIX="
   ];
 
+  passthru = {
+    tests.version = testers.testVersion {
+      command = "${lib.getExe finalAttrs.finalPackage} --version";
+      package = finalAttrs.finalPackage;
+    };
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "ping with HTTP requests";
     homepage = "https://vanheusden.com/httping";
@@ -61,4 +71,4 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     platforms = platforms.linux ++ platforms.darwin;
   };
-}
+})
