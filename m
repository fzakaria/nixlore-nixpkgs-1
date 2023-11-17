From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix long error messages in nix-instantiate
Date: Fri, 17 Nov 2023 22:58:08 +0000
Message-ID: <267048.rc1397972977@nixpkgs.nixlore.dev>
In-Reply-To: <267048.patch.ca97497bfdd7@nixpkgs.nixlore.dev>
References: <267048@nixpkgs.nixlore.dev> <267048.patch.ca97497bfdd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267048#discussion_r1397972977
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/default.nix b/pkgs/test/nixpkgs-check-by-name/default.nix
> @@ -34,7 +38,12 @@ let
> [...]
>          cargo clippy -- -D warnings
>        '';
> +      postInstall = ''
> +        wrapProgram $out/bin/nixpkgs-check-by-name \
> +          --set NIX_CHECK_BY_NAME_EXPR_PATH "$NIX_CHECK_BY_NAME_EXPR_PATH"
> +      '';
>        passthru.shell = mkShell {
> +        env.NIX_CHECK_BY_NAME_EXPR_PATH = runtimeExprPath;

Very subtle (I only realised this later): Since this is used for development, it should not use the path in the store, but rather the local path, such that changes to the file immediately apply without having to re-enter the shell.

```suggestion
        env.NIX_CHECK_BY_NAME_EXPR_PATH = toString runtimeExprPath;
```
