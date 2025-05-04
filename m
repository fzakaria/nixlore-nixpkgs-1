From: "Sebastian Rieger" <sebastian.rieger@informatik.hs-fulda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] containerlab: add version check
Date: Sun, 04 May 2025 10:45:07 +0000
Message-ID: <404091.patch.6c83a7c6104d@nixpkgs.nixlore.dev>
In-Reply-To: <404091@nixpkgs.nixlore.dev>
References: <404091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404091/commits/6c83a7c6104d1e11ca7d2593a04f0d1271f9f425
X-GitHub-Login: srieger1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

checks the version after building the package as suggested by @Aleksanaa
---
 pkgs/by-name/co/containerlab/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/co/containerlab/package.nix b/pkgs/by-name/co/containerlab/package.nix
index 92a028ff4b49..d58db901cd19 100644
--- a/pkgs/by-name/co/containerlab/package.nix
+++ b/pkgs/by-name/co/containerlab/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  versionCheckHook
 }:
 
 buildGoModule rec {
@@ -41,6 +42,12 @@ buildGoModule rec {
       --zsh <($out/bin/containerlab completion zsh)
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+
   meta = {
     description = "Container-based networking lab";
     homepage = "https://containerlab.dev/";
