From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skeema: use finalAttrs
Date: Sun, 01 Jun 2025 07:33:29 +0000
Message-ID: <412855.patch.dfaf6ef23352@nixpkgs.nixlore.dev>
In-Reply-To: <412855@nixpkgs.nixlore.dev>
References: <412855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412855/commits/dfaf6ef23352ea5cda0d6643698f41b00a8b07ac
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skeema/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sk/skeema/package.nix b/pkgs/by-name/sk/skeema/package.nix
index a431b12abb36..a9a84e9c9517 100644
--- a/pkgs/by-name/sk/skeema/package.nix
+++ b/pkgs/by-name/sk/skeema/package.nix
@@ -4,17 +4,16 @@
   fetchFromGitHub,
   coreutils,
   testers,
-  skeema,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "skeema";
   version = "1.12.3";
 
   src = fetchFromGitHub {
     owner = "skeema";
     repo = "skeema";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-3sxUy/TkacuRN8UDGgrvkdUQi//6VufoYoVFN1+X3BM=";
   };
 
@@ -58,7 +57,7 @@ buildGoModule rec {
     [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
 
   passthru.tests.version = testers.testVersion {
-    package = skeema;
+    package = finalAttrs.finalPackage;
   };
 
   meta = {
@@ -68,4 +67,4 @@ buildGoModule rec {
     maintainers = with lib.maintainers; [ aaronjheng ];
     mainProgram = "skeema";
   };
-}
+})
