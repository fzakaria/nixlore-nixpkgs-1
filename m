From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-by-name: Update .envrc to avoid using deprecated command
Date: Sat, 16 Mar 2024 03:16:59 +0000
Message-ID: <296324.rc1527037687@nixpkgs.nixlore.dev>
In-Reply-To: <296324.patch.d7750c43b281@nixpkgs.nixlore.dev>
References: <296324@nixpkgs.nixlore.dev> <296324.patch.d7750c43b281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296324#discussion_r1527037687
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/.envrc b/pkgs/test/nixpkgs-check-by-name/.envrc
> @@ -1,7 +1,7 @@
> -if has nix_direnv_watch_file; then
> -  nix_direnv_watch_file default.nix shell.nix
> -else
> +if has watch_file; then
>    watch_file default.nix shell.nix
> +else
> +  nix_direnv_watch_file default.nix shell.nix
>  fi

I believe we can actually remove the entire thing new!

```suggestion
```

This was originally necessary due to combination of https://github.com/nix-community/nix-direnv/issues/409 and https://github.com/nix-community/nix-direnv/issues/408, but these are fixed now (which also indirectly caused the deprecation of `nix_direnv_watch_file`!)

I don't have these direnv fixes installed locally yet so I can't check that it fully works myself (and indeed will cause problems for me until I update direnv, but that's fine). Can you verify that this works by patching the `default.nix` file like this:

```diff
diff --git a/pkgs/test/nixpkgs-check-by-name/default.nix b/pkgs/test/nixpkgs-check-by-name/default.nix
index 8836da1f403f..77a0b6f8ae9e 100644
--- a/pkgs/test/nixpkgs-check-by-name/default.nix
+++ b/pkgs/test/nixpkgs-check-by-name/default.nix
@@ -60,6 +60,7 @@ let
           --set NIX_CHECK_BY_NAME_EXPR_PATH "$NIX_CHECK_BY_NAME_EXPR_PATH"
       '';
       passthru.shell = mkShell {
+        env.SOME_ENV = "test";
         env.NIX_CHECK_BY_NAME_EXPR_PATH = toString runtimeExprPath;
         env.NIX_PATH = "test-nixpkgs=${toString testNixpkgsPath}:test-nixpkgs/lib=${toString nixpkgsLibPath}";
         inputsFrom = [ package ];
```

Then pressing e.g. Enter in a terminal, making sure that the environments gets reloaded, then run

```
$ echo $SOME_ENV
```

Which should output `test` :)
