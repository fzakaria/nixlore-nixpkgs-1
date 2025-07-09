From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mbake: install completions
Date: Wed, 09 Jul 2025 19:46:56 +0000
Message-ID: <423878.patch.560499df59a0@nixpkgs.nixlore.dev>
In-Reply-To: <423878@nixpkgs.nixlore.dev>
References: <423878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423878/commits/560499df59a04f1f9963ff5871b41ffe0da4aa88
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mbake/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/mb/mbake/package.nix b/pkgs/by-name/mb/mbake/package.nix
index b74b91d03f3b..55409a020ab1 100644
--- a/pkgs/by-name/mb/mbake/package.nix
+++ b/pkgs/by-name/mb/mbake/package.nix
@@ -1,6 +1,8 @@
 {
+  stdenv,
   lib,
   fetchFromGitHub,
+  installShellFiles,
   python3Packages,
   versionCheckHook,
 }:
@@ -18,6 +20,7 @@ python3Packages.buildPythonApplication rec {
   };
 
   build-system = [
+    installShellFiles
     python3Packages.hatchling
   ];
 
@@ -26,6 +29,13 @@ python3Packages.buildPythonApplication rec {
     typer
   ];
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd mbake \
+      --bash <($out/bin/mbake completions bash) \
+      --fish <($out/bin/mbake completions fish) \
+      --zsh <($out/bin/mbake completions zsh)
+  '';
+
   nativeCheckInputs = [
     python3Packages.pytestCheckHook
     versionCheckHook
