From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolibarr: 20.0.3 -> 20.0.4
Date: Fri, 21 Feb 2025 10:38:53 +0000
Message-ID: <383888.patch.7fce038187cd@nixpkgs.nixlore.dev>
In-Reply-To: <383888@nixpkgs.nixlore.dev>
References: <383888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383888/commits/7fce038187cd6c5e2d438711376dca673b71da0b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Dolibarr/dolibarr/compare/refs/tags/20.0.3...20.0.4

Changelog: https://github.com/Dolibarr/dolibarr/releases/tag/20.0.4
---
 pkgs/by-name/do/dolibarr/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/do/dolibarr/package.nix b/pkgs/by-name/do/dolibarr/package.nix
index 7b9f19afd249..fb40bffd630b 100644
--- a/pkgs/by-name/do/dolibarr/package.nix
+++ b/pkgs/by-name/do/dolibarr/package.nix
@@ -1,6 +1,6 @@
 {
-  stdenv,
   lib,
+  stdenv,
   fetchFromGitHub,
   nixosTests,
   stateDir ? "/var/lib/dolibarr",
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dolibarr";
-  version = "20.0.3";
+  version = "20.0.4";
 
   src = fetchFromGitHub {
     owner = "Dolibarr";
     repo = "dolibarr";
     tag = finalAttrs.version;
-    hash = "sha256-JqCDFdOkVQb9zH/ZCm7LsQktYDXXaB+0lS3HWqxE3YM=";
+    hash = "sha256-CAVSW/OU8JW8zfu9pK8u2szvTJWPaQzEQcGriHi4s1E=";
   };
 
   dontBuild = true;
@@ -36,7 +36,9 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r * $out
   '';
 
-  passthru.tests = { inherit (nixosTests) dolibarr; };
+  passthru.tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    inherit (nixosTests) dolibarr;
+  };
 
   meta = {
     description = "Enterprise resource planning (ERP) and customer relationship manager (CRM) server";
