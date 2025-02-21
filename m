From: =?utf-8?q?Maximilian_G=C3=BCntner?= <code@mguentner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openapi-changes: 0.0.68 -> 0.0.75
Date: Fri, 21 Feb 2025 14:56:03 +0000
Message-ID: <383963.patch.44b572943f4f@nixpkgs.nixlore.dev>
In-Reply-To: <383963@nixpkgs.nixlore.dev>
References: <383963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383963/commits/44b572943f4fd53940136fe668cd212e8adb66ef
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added gitUpdater for automatic updates
switch back to buildGoModule
---
 pkgs/by-name/op/openapi-changes/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openapi-changes/package.nix b/pkgs/by-name/op/openapi-changes/package.nix
index 05bec35664f1..de4ff817b7f9 100644
--- a/pkgs/by-name/op/openapi-changes/package.nix
+++ b/pkgs/by-name/op/openapi-changes/package.nix
@@ -1,20 +1,21 @@
 {
   lib,
-  buildGo123Module,
+  buildGoModule,
   fetchFromGitHub,
   git,
+  gitUpdater,
   makeWrapper,
 }:
 
-buildGo123Module rec {
+buildGoModule rec {
   pname = "openapi-changes";
-  version = "0.0.68";
+  version = "0.0.75";
 
   src = fetchFromGitHub {
     owner = "pb33f";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-v+THD4ZWnpeuxLfxaA4LUGdYV3X5rUKeCWq9HIub59Y=";
+    hash = "sha256-/bUnCN+/Gs5RW3N5fl0/ucwMG4mrYPG0syYMMqIQzIQ=";
   };
 
   # this test requires the `.git` of the project to be present
@@ -28,7 +29,11 @@ buildGo123Module rec {
     wrapProgram $out/bin/openapi-changes --prefix PATH : ${lib.makeBinPath [ git ]}
   '';
 
-  vendorHash = "sha256-IiI+mSbJNEpM6rryGtAnGSOcY2RXnvqXTZmZ82L1HPc=";
+  vendorHash = "sha256-bcQAXPw4x+oXx3L0vypbqp96nYdcjQo6M3yOwFbIdpg=";
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
 
   meta = with lib; {
     description = "World's sexiest OpenAPI breaking changes detector";
