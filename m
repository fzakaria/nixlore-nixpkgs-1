From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: init at 1.0.8-1
Date: Fri, 01 Nov 2024 11:07:13 +0000
Message-ID: <330996.rc1825705425@nixpkgs.nixlore.dev>
In-Reply-To: <330996.patch.c6f9db473407@nixpkgs.nixlore.dev>
References: <330996@nixpkgs.nixlore.dev> <330996.patch.c6f9db473407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330996#discussion_r1825705425
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +    mkdir -p $out/share/fish-lsp
> +    cp -r . $out/share/fish-lsp
> +
> +    makeWrapper ${lib.getExe nodejs} "$out/bin/fish-lsp" \
> +      --add-flags "$out/share/fish-lsp/out/cli.js"
> +
> +    ${lib.optionalString stdenv.buildPlatform.canExecute stdenv.hostPlatform ''

Forgot parenthesis. Sorry!

```suggestion
    ${lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
