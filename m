From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sarif-fmt: testers.testVersion -> versionCheckHook
Date: Mon, 15 Jul 2024 18:54:47 +0000
Message-ID: <327456.patch.f3d6c633b452@nixpkgs.nixlore.dev>
In-Reply-To: <327456@nixpkgs.nixlore.dev>
References: <327456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327456/commits/f3d6c633b452c02de29019a93f3c28dff6de2b4d
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this results in less ugly recursion
---
 pkgs/by-name/sa/sarif-fmt/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sarif-fmt/package.nix b/pkgs/by-name/sa/sarif-fmt/package.nix
index 78e0ac9c058f..aa61af8f1375 100644
--- a/pkgs/by-name/sa/sarif-fmt/package.nix
+++ b/pkgs/by-name/sa/sarif-fmt/package.nix
@@ -4,8 +4,7 @@
   fetchCrate,
   rustPlatform,
   nix-update-script,
-  sarif-fmt,
-  testers,
+  versionCheckHook,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "sarif-fmt";
@@ -33,8 +32,10 @@ rustPlatform.buildRustPackage rec {
     "--skip=test_clipp"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru = {
-    tests.version = testers.testVersion { package = sarif-fmt; };
     updateScript = nix-update-script { };
   };
 
