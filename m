From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] yarr: switch to versionCheckHook
Date: Fri, 28 Mar 2025 08:04:56 +0000
Message-ID: <393922.patch.3590df4d9fba@nixpkgs.nixlore.dev>
In-Reply-To: <393922@nixpkgs.nixlore.dev>
References: <393922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393922/commits/3590df4d9fba7f8dc45b4c60486fd82880b21f16
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/ya/yarr/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ya/yarr/package.nix b/pkgs/by-name/ya/yarr/package.nix
index 85a5b0f95274..1329b2556e5a 100644
--- a/pkgs/by-name/ya/yarr/package.nix
+++ b/pkgs/by-name/ya/yarr/package.nix
@@ -2,8 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  testers,
-  yarr,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
@@ -31,11 +30,9 @@ buildGoModule rec {
     "sqlite_json"
   ];
 
-
-  passthru.tests.version = testers.testVersion {
-    package = yarr;
-    version = "v${version}";
-  };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
 
   meta = with lib; {
     description = "Yet another rss reader";
