From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] calibre-web: only use nixosTests on linux
Date: Thu, 27 Mar 2025 01:09:26 +0000
Message-ID: <393574.patch.32308c1fca09@nixpkgs.nixlore.dev>
In-Reply-To: <393574@nixpkgs.nixlore.dev>
References: <393574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393574/commits/32308c1fca09a93ec7faec20ca073883906b84f9
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c303ae59c7bbe614aea8b585bdaca20f33f79392)
---
 pkgs/by-name/ca/calibre-web/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/calibre-web/package.nix b/pkgs/by-name/ca/calibre-web/package.nix
index 7a4ae13160ff..00d520a94e5b 100644
--- a/pkgs/by-name/ca/calibre-web/package.nix
+++ b/pkgs/by-name/ca/calibre-web/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   nix-update-script,
   nixosTests,
@@ -139,7 +140,7 @@ python3Packages.buildPythonApplication rec {
   pythonImportsCheck = [ "calibreweb" ];
 
   passthru = {
-    tests.calibre-web = nixosTests.calibre-web;
+    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux { inherit (nixosTests) calibre-web; };
     updateScript = nix-update-script { };
   };
 
