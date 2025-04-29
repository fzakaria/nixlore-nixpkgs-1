From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fleetctl: keep in sync with fleet
Date: Tue, 29 Apr 2025 18:21:12 +0000
Message-ID: <402876.patch.e1b2c7837871@nixpkgs.nixlore.dev>
In-Reply-To: <402876@nixpkgs.nixlore.dev>
References: <402876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402876/commits/e1b2c7837871f7599128647c5740150a95d00985
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both tools are used together they should be kept in sync.
---
 pkgs/by-name/fl/fleetctl/package.nix | 29 +++++++++++++---------------
 1 file changed, 13 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/fl/fleetctl/package.nix b/pkgs/by-name/fl/fleetctl/package.nix
index 8cb6bd248b26..e518e12f8047 100644
--- a/pkgs/by-name/fl/fleetctl/package.nix
+++ b/pkgs/by-name/fl/fleetctl/package.nix
@@ -1,44 +1,41 @@
 {
   lib,
   buildGoModule,
-  fetchFromGitHub,
+  fleet,
   writableTmpDirAsHomeHook,
   versionCheckHook,
   stdenv,
 }:
 
-buildGoModule rec {
-  pname = "fleectl";
-  version = "4.67.1";
+buildGoModule (finalAttrs: {
+  pname = "fleetctl";
 
-  src = fetchFromGitHub {
-    owner = "fleetdm";
-    repo = "fleet";
-    tag = "fleet-v${version}";
-    hash = "sha256-shaOPK7BbIDARopzGehlIA6aPdRiFRP9hrFRNO3kfGA=";
-  };
-  vendorHash = "sha256-UkdHwjCcxNX7maI4QClLm5WWaLXwGlEu80eZXVoYy60=";
+  inherit (fleet) version src vendorHash;
 
   subPackages = [
     "cmd/fleetctl"
   ];
 
   ldflags = [
-    "-X github.com/fleetdm/fleet/v4/server/version.appName=${pname}"
-    "-X github.com/fleetdm/fleet/v4/server/version.version=${version}"
+    "-X github.com/fleetdm/fleet/v4/server/version.appName=fleetctl"
+    "-X github.com/fleetdm/fleet/v4/server/version.version=${finalAttrs.version}"
   ];
 
   nativeCheckInputs = [
     writableTmpDirAsHomeHook
-    versionCheckHook
   ];
 
   # Try to access /var/empty/.goquery/history subfolders
   doCheck = !stdenv.hostPlatform.isDarwin;
+  doInstallCheck = !stdenv.hostPlatform.isDarwin;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
 
   meta = {
     homepage = "https://github.com/fleetdm/fleet";
-    changelog = "https://github.com/fleetdm/fleet/releases/tag/fleet-v${version}";
+    changelog = "https://github.com/fleetdm/fleet/releases/tag/fleet-v${finalAttrs.version}";
     description = "CLI tool for managing Fleet";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
@@ -46,4 +43,4 @@ buildGoModule rec {
     ];
     mainProgram = "fleetctl";
   };
-}
+})
