From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] aws-shell: use `writableTmpDirAsHomeHook`
Date: Thu, 30 Jan 2025 19:56:57 +0000
Message-ID: <378110.patch.15fa6bec0186@nixpkgs.nixlore.dev>
In-Reply-To: <378110@nixpkgs.nixlore.dev>
References: <378110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378110/commits/15fa6bec0186947548e98c895eacf6a2f47a4bbb
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-shell/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/aw/aws-shell/package.nix b/pkgs/by-name/aw/aws-shell/package.nix
index 5b1222f5ef84..ed7646e6446c 100644
--- a/pkgs/by-name/aw/aws-shell/package.nix
+++ b/pkgs/by-name/aw/aws-shell/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitHub,
   awscli,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -38,12 +39,9 @@ python3Packages.buildPythonApplication rec {
 
   nativeCheckInputs = with python3Packages; [
     pytestCheckHook
+    writableTmpDirAsHomeHook
   ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   meta = {
     homepage = "https://github.com/awslabs/aws-shell";
     description = "Integrated shell for working with the AWS CLI";
