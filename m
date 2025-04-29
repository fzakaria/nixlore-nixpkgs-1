From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fleet: 4.67.1 -> 4.67.2
Date: Tue, 29 Apr 2025 18:21:11 +0000
Message-ID: <402876.patch.4d3c001e7f99@nixpkgs.nixlore.dev>
In-Reply-To: <402876@nixpkgs.nixlore.dev>
References: <402876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402876/commits/4d3c001e7f990c77d518ccf363f430247e4d39a7
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fleetdm/fleet/releases/tag/fleet-v4.67.2

Also fixes gthe hash mismatch because the src hash of a
previous version was used.
---
 pkgs/by-name/fl/fleet/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fl/fleet/package.nix b/pkgs/by-name/fl/fleet/package.nix
index 5aee04b633e4..71338621fefd 100644
--- a/pkgs/by-name/fl/fleet/package.nix
+++ b/pkgs/by-name/fl/fleet/package.nix
@@ -1,23 +1,21 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   buildGoModule,
-  writableTmpDirAsHomeHook,
   versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "fleet";
-  version = "4.67.1";
+  version = "4.67.2";
 
   src = fetchFromGitHub {
     owner = "fleetdm";
     repo = "fleet";
     tag = "fleet-v${finalAttrs.version}";
-    hash = "sha256-cZ0YTFcyPt7NMZUDZCdlVPTuhwRy7mTp7JCdINqiwOM=";
+    hash = "sha256-iMLD9M4EzXHRxvc5px9UcXEdjRIO1jm+hYwhaYaFON8=";
   };
-  vendorHash = "sha256-gFAotYho18Jn8MaFK6ShoMA1VLXVENcrASvHWZGFOFg=";
+  vendorHash = "sha256-UkdHwjCcxNX7maI4QClLm5WWaLXwGlEu80eZXVoYy60=";
 
   subPackages = [
     "cmd/fleet"
@@ -28,11 +26,6 @@ buildGoModule (finalAttrs: {
     "-X github.com/fleetdm/fleet/v4/server/version.version=${finalAttrs.version}"
   ];
 
-  doCheck = true;
-  nativeCheckInputs = [
-    writableTmpDirAsHomeHook
-  ];
-
   doInstallCheck = true;
   versionCheckProgramArg = "version";
   nativeInstallCheckInputs = [
