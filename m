From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eks-node-modules: 0.6.0 -> 0.7.1 & fix build
Date: Sun, 23 Feb 2025 22:49:05 +0000
Message-ID: <384621.patch.028d47c20af1@nixpkgs.nixlore.dev>
In-Reply-To: <384621@nixpkgs.nixlore.dev>
References: <384621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384621/commits/028d47c20af1a068c5b69a3cf6c03ad4717db38e
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ek/eks-node-viewer/package.nix | 30 +++++++++++----------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ek/eks-node-viewer/package.nix b/pkgs/by-name/ek/eks-node-viewer/package.nix
index 3137fb30c3b3..3b14dc2f441d 100644
--- a/pkgs/by-name/ek/eks-node-viewer/package.nix
+++ b/pkgs/by-name/ek/eks-node-viewer/package.nix
@@ -2,22 +2,23 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  testers,
-  eks-node-viewer,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
   pname = "eks-node-viewer";
-  version = "0.6.0";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "awslabs";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-BK84hxbwZSJDO5WoyborJnVBS5pB69jTMU1csgiT0sw=";
+    tag = "v${version}";
+    hash = "sha256-KdddfixQewj30rIC1qZzyS3h/jq+RdxId9WgQPqW8nE=";
   };
 
-  vendorHash = "sha256-EJAL5jNftA/g5H6WUMBJ98EyRp7QJ1C53EKr6GRz71I=";
+  vendorHash = "sha256-yTF1PRRUlJ27ZrKO0FW4IztIE1Wo05qixTCFvETg358=";
+
+  excludedPackages = [ "hack" ];
 
   ldflags = [
     "-s"
@@ -27,17 +28,18 @@ buildGoModule rec {
     "-X=main.version=${version}"
   ];
 
-  passthru.tests = {
-    version = testers.testVersion {
-      package = eks-node-viewer;
-    };
-  };
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
 
-  meta = with lib; {
+  meta = {
     description = "Tool to visualize dynamic node usage within a cluster";
     homepage = "https://github.com/awslabs/eks-node-viewer";
     changelog = "https://github.com/awslabs/eks-node-viewer/releases/tag/${src.rev}";
-    license = licenses.asl20;
-    maintainers = [ maintainers.ivankovnatsky ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ivankovnatsky ];
+    mainProgram = "eks-node-viewer";
   };
 }
