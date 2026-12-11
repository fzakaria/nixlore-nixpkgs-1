From: "Ole" <106068315+MrGBear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] summon: 0.11.0 -> 0.13.0
Date: Fri, 11 Dec 2026 12:17:35 +0000
Message-ID: <600764.patch.7ac5915e3aa0@nixpkgs.nixlore.dev>
In-Reply-To: <600764@nixpkgs.nixlore.dev>
References: <600764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600764/commits/7ac5915e3aa04ca676ba9743c7abba6a9166e19a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cyberark/summon/blob/v0.13.0/CHANGELOG.md

Assisted-by: OpenCode (GPT-6.1 Sol)
(cherry picked from commit 4ac3a521b4b2b0d5c940034807e17d4f37430c2c)
---
 pkgs/by-name/su/summon/fix-go-mod.patch | 12 ++++++++++++
 pkgs/by-name/su/summon/package.nix      | 18 +++++++++++++++---
 2 files changed, 27 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/su/summon/fix-go-mod.patch

diff --git a/pkgs/by-name/su/summon/fix-go-mod.patch b/pkgs/by-name/su/summon/fix-go-mod.patch
new file mode 100644
index 000000000000..8af4e2015eb3
--- /dev/null
+++ b/pkgs/by-name/su/summon/fix-go-mod.patch
@@ -0,0 +1,12 @@
+Remove the floating SDK override so dependency resolution uses the version
+already declared in go.mod.
+
+diff --git a/go.mod b/go.mod
+--- a/go.mod
++++ b/go.mod
+@@ -40,5 +40 @@
+ )
+-
+-// Automated release process replaces
+-// DO NOT EDIT: CHANGES TO THE 3 BELOW LINES WILL BREAK AUTOMATED RELEASES
+-replace github.com/cyberark/conjur-api-go => github.com/cyberark/conjur-api-go latest
diff --git a/pkgs/by-name/su/summon/package.nix b/pkgs/by-name/su/summon/package.nix
index 68b0f657c11b..1b6aadb12c2a 100644
--- a/pkgs/by-name/su/summon/package.nix
+++ b/pkgs/by-name/su/summon/package.nix
@@ -2,27 +2,39 @@
   buildGoModule,
   fetchFromGitHub,
   lib,
+  testers,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "summon";
-  version = "0.11.0";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
     owner = "cyberark";
     repo = "summon";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-qJBJ5zxILl9lxPH67j6r2H7K8WRpKZo5vqe4nIaL35w=";
+    hash = "sha256-bP5AaxyAJogPGefWZdDCkl3aYPVJcPAuaop4XYKcCfM=";
   };
 
-  vendorHash = "sha256-7fyHgbmP+lm1F3wGKrNvhaWyLk10aIu4JSRqSZeGrdU=";
+  vendorHash = "sha256-eMW9HHbMR3Q3o/5Y1FKKstnEdtuPrR3cQeBUWJvsBEk=";
 
   subPackages = [ "cmd" ];
 
+  patches = [ ./fix-go-mod.patch ];
+
+  ldflags = [
+    "-X github.com/cyberark/summon/pkg/version.Version=${finalAttrs.version}"
+    "-X github.com/cyberark/summon/pkg/version.Tag=nix"
+  ];
+
   postInstall = ''
     mv $out/bin/cmd $out/bin/summon
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = finalAttrs.finalPackage;
+  };
+
   meta = {
     description = "CLI that provides on-demand secrets access for common DevOps tools";
     mainProgram = "summon";
