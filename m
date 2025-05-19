From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vectorcode: install shell completions
Date: Mon, 19 May 2025 22:44:48 +0000
Message-ID: <408885.patch.517cde4cff6e@nixpkgs.nixlore.dev>
In-Reply-To: <408885@nixpkgs.nixlore.dev>
References: <408885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408885/commits/517cde4cff6e1df04596ef592ac2dbdb9bef469c
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectorcode/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index 7c86b426cec2..2a422966a661 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  installShellFiles,
   versionCheckHook,
 
   lspSupport ? true,
@@ -63,10 +64,17 @@ python3Packages.buildPythonApplication rec {
     ];
   };
 
+  postInstall = ''
+    $out/bin/vectorcode --print-completion=bash >vectorcode.bash
+    $out/bin/vectorcode --print-completion=zsh >vectorcode.zsh
+    installShellCompletion vectorcode.{bash,zsh}
+  '';
+
   pythonImportsCheck = [ "vectorcode" ];
 
   nativeCheckInputs =
     [
+      installShellFiles
       versionCheckHook
     ]
     ++ (with python3Packages; [
