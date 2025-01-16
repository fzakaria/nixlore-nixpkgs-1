From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-nuke: 2.25.0 -> 3.44.0
Date: Thu, 16 Jan 2025 11:54:16 +0000
Message-ID: <374286.patch.7b23fdcdd70e@nixpkgs.nixlore.dev>
In-Reply-To: <374286@nixpkgs.nixlore.dev>
References: <374286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374286/commits/7b23fdcdd70e8d9e1dcf3ffaf9a8e154127f2f95
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-nuke/package.nix | 55 +++++++++++++++++++---------
 1 file changed, 38 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/aw/aws-nuke/package.nix b/pkgs/by-name/aw/aws-nuke/package.nix
index 301e5bcb770b..dc5c5c87949a 100644
--- a/pkgs/by-name/aw/aws-nuke/package.nix
+++ b/pkgs/by-name/aw/aws-nuke/package.nix
@@ -3,22 +3,23 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  stdenv,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 buildGoModule rec {
   pname = "aws-nuke";
-  version = "2.25.0";
+  version = "3.44.0";
 
   src = fetchFromGitHub {
-    owner = "rebuy-de";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-Yc9GXdcSKPvwddh+QU2/pBC0XIqA53wpd0VNKOqppbU=";
+    owner = "ekristen";
+    repo = "aws-nuke";
+    tag = "v${version}";
+    hash = "sha256-cYKVKJWIX3MqjN4LzNjBuvdsUSxF63L5MaFxW9gzyQQ=";
   };
 
-  vendorHash = "sha256-FZ92JoyPYysYhl7iQZ8X32BDyNKL1UbOgq7EhHyqb5A=";
-
-  nativeBuildInputs = [ installShellFiles ];
+  vendorHash = "sha256-NPp6ivngNX0cQCUx4ZEP29t3+uuy5o1z0KcA65YUZ9k=";
 
   overrideModAttrs = _: {
     preBuild = ''
@@ -26,28 +27,48 @@ buildGoModule rec {
     '';
   };
 
-  doCheck = false;
-
   subPackages = [ "." ];
 
   ldflags = [
     "-s"
     "-w"
+    "-X github.com/ekristen/aws-nuke/v${lib.versions.major version}/pkg/common.SUMMARY=${version}"
   ];
 
-  postInstall = ''
+  nativeBuildInputs = [ installShellFiles ];
+
+  doCheck = false;
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd aws-nuke \
       --bash <($out/bin/aws-nuke completion bash) \
       --fish <($out/bin/aws-nuke completion fish) \
       --zsh <($out/bin/aws-nuke completion zsh)
   '';
 
-  meta = with lib; {
-    description = "Nuke a whole AWS account and delete all its resources";
-    homepage = "https://github.com/rebuy-de/aws-nuke";
-    changelog = "https://github.com/rebuy-de/aws-nuke/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ grahamc ];
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = "--version";
+
+  postInstallCheck = ''
+    $out/bin/aws-nuke resource-types | grep "IAMUser"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Remove all the resources from an AWS account";
+    homepage = "https://github.com/ekristen/aws-nuke";
+    changelog = "https://github.com/ekristen/aws-nuke/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ grahamc ];
     mainProgram = "aws-nuke";
+    # fork/exec exe/mockgen: exec format error
+    # resources/autoscaling_mock_test.go:1: running "../mocks/generate_mocks.sh": exit status 1
+    broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
   };
 }
