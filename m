From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbake: init at 1.2.4
Date: Thu, 26 Jun 2025 22:17:11 +0000
Message-ID: <419994.c3010316505@nixpkgs.nixlore.dev>
In-Reply-To: <419994@nixpkgs.nixlore.dev>
References: <419994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419994#issuecomment-3010316505
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch installs shell completion files for Bash, I couldn't manage to get it to work for ZSH nor FISH and that should be brought to upstream's attention.

I tried `SHELL=` and `zsh -c` but it didn't succeed.
```diff
diff --git a/pkgs/by-name/mb/mbake/package.nix b/pkgs/by-name/mb/mbake/package.nix
index 9265500857d7..a36ef9060615 100644
--- a/pkgs/by-name/mb/mbake/package.nix
+++ b/pkgs/by-name/mb/mbake/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   python3Packages,
+  installShellFiles,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -26,6 +27,13 @@ python3Packages.buildPythonApplication rec {
     typer
   ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd mbake \
+      --bash <($out/bin/mbake --show-completion)
+  '';
+
   nativeCheckInputs = [ python3Packages.pytestCheckHook ];
 
   pythonImportsCheck = [ "bake" ];
```
