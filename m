From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] adu: migrate to versionCheckHook
Date: Fri, 04 Jul 2025 12:38:55 +0000
Message-ID: <422405.patch.c4ac7eb951f5@nixpkgs.nixlore.dev>
In-Reply-To: <422405@nixpkgs.nixlore.dev>
References: <422405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422405/commits/c4ac7eb951f562376409f66f07fe4a5117b12c69
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdu/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gd/gdu/package.nix b/pkgs/by-name/gd/gdu/package.nix
index 6badd8e73021..b5053e2c1d41 100644
--- a/pkgs/by-name/gd/gdu/package.nix
+++ b/pkgs/by-name/gd/gdu/package.nix
@@ -4,8 +4,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
-  testers,
-  gdu,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
@@ -21,7 +20,10 @@ buildGoModule rec {
 
   vendorHash = "sha256-aKhHC3sPRyi/l9BxeUgx+3TdYulb0cI9WxuPvbLoswg=";
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    versionCheckHook
+  ];
 
   ldflags = [
     "-s"
@@ -46,7 +48,7 @@ buildGoModule rec {
     "-skip=TestAnalyzePathWithIgnoring"
   ];
 
-  passthru.tests.version = testers.testVersion { package = gdu; };
+  doInstallCheck = true;
 
   meta = {
     description = "Disk usage analyzer with console interface";
