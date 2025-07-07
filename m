From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] kubescape: use writableTmpDirAsHomeHook
Date: Mon, 07 Jul 2025 11:09:29 +0000
Message-ID: <423172.patch.6a89c5249034@nixpkgs.nixlore.dev>
In-Reply-To: <423172@nixpkgs.nixlore.dev>
References: <423172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423172/commits/6a89c52490346a98f2c3a0ba0d30a86196ead015
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubescape/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubescape/package.nix b/pkgs/by-name/ku/kubescape/package.nix
index 71bf911ab05a..c46ca6f0a6fd 100644
--- a/pkgs/by-name/ku/kubescape/package.nix
+++ b/pkgs/by-name/ku/kubescape/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   git,
+  writableTmpDirAsHomeHook,
   installShellFiles,
   versionCheckHook,
 }:
@@ -31,7 +32,10 @@ buildGoModule (finalAttrs: {
     versionCheckHook
   ];
 
-  nativeCheckInputs = [ git ];
+  nativeCheckInputs = [
+    git
+    writableTmpDirAsHomeHook
+  ];
 
   ldflags = [
     "-s"
@@ -40,8 +44,6 @@ buildGoModule (finalAttrs: {
   ];
 
   preCheck = ''
-    export HOME=$(mktemp -d)
-
     # Remove tests that use networking
     rm core/pkg/resourcehandler/urlloader_test.go
     rm core/pkg/opaprocessor/*_test.go
