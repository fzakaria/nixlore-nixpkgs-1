From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: init at 1.0.8-1
Date: Fri, 01 Nov 2024 11:09:50 +0000
Message-ID: <330996.rc1825707201@nixpkgs.nixlore.dev>
In-Reply-To: <330996.rc1825628063@nixpkgs.nixlore.dev>
References: <330996@nixpkgs.nixlore.dev> <330996.rc1825628063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330996#discussion_r1825707201
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    yarnConfigHook
> +    npmHooks.npmInstallHook
> +    nodejs
> +    installShellFiles
> +    makeWrapper
> +    # fish-lsp dependencies
> +    fish
> +    which

I think we should add those packages to the wrapper if they are sometimes used at runtime.

Like this patch:

```diff
diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
index bc9ceb51ecb8..cefbdbaf366a 100644
--- a/pkgs/by-name/fi/fish-lsp/package.nix
+++ b/pkgs/by-name/fi/fish-lsp/package.nix
@@ -36,9 +36,7 @@ stdenv.mkDerivation rec {
     nodejs
     installShellFiles
     makeWrapper
-    # fish-lsp dependencies
     fish
-    which
   ];
 
   yarnBuildScript = "setup";
@@ -54,7 +52,8 @@ stdenv.mkDerivation rec {
     cp -r . $out/share/fish-lsp
 
     makeWrapper ${lib.getExe nodejs} "$out/bin/fish-lsp" \
-      --add-flags "$out/share/fish-lsp/out/cli.js"
+      --add-flags "$out/share/fish-lsp/out/cli.js" \
+      --prefix PATH : "${lib.makeBinPath [fish which]}"
 
     ${lib.optionalString stdenv.buildPlatform.canExecute stdenv.hostPlatform ''
       installShellCompletion --cmd fish-lsp \
```
