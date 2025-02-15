From: "Neyts Zupan" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgweb: fix tests
Date: Sat, 15 Feb 2025 12:09:58 +0000
Message-ID: <382297.patch.f6a54e46f8d9@nixpkgs.nixlore.dev>
In-Reply-To: <382297@nixpkgs.nixlore.dev>
References: <382297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382297/commits/f6a54e46f8d94c1087b6d9ebaa9b34efab2cb2b7
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Register NixOS tests from https://github.com/NixOS/nixpkgs/pull/382268
in passthru.tests so they automatically run when the package version
is updated.

Refs https://github.com/Thaigersprint/thaigersprint-2025/issues/1
---
 pkgs/by-name/pg/pgweb/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pg/pgweb/package.nix b/pkgs/by-name/pg/pgweb/package.nix
index 9de3a6cd89ed..7b59121c4f54 100644
--- a/pkgs/by-name/pg/pgweb/package.nix
+++ b/pkgs/by-name/pg/pgweb/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   testers,
   pgweb,
+  nixosTests,
 }:
 
 buildGoModule rec {
@@ -41,10 +42,13 @@ buildGoModule rec {
       "${builtins.concatStringsSep "|" skippedTests}"
     ];
 
-  passthru.tests.version = testers.testVersion {
-    version = "v${version}";
-    package = pgweb;
-    command = "pgweb --version";
+  passthru.tests = {
+    version = testers.testVersion {
+      version = "v${version}";
+      package = pgweb;
+      command = "pgweb --version";
+    };
+    integration_test = nixosTests.pgweb;
   };
 
   meta = with lib; {
