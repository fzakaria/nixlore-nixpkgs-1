From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-lsp: init at 1.0.8-1
Date: Fri, 01 Nov 2024 09:27:09 +0000
Message-ID: <330996.rc1825626729@nixpkgs.nixlore.dev>
In-Reply-To: <330996.patch.c6f9db473407@nixpkgs.nixlore.dev>
References: <330996@nixpkgs.nixlore.dev> <330996.patch.c6f9db473407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330996#discussion_r1825626729
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    mkdir -p $out/share/fish-lsp
> +    cp -r . $out/share/fish-lsp
> +
> +    makeWrapper ${lib.getExe nodejs} "$out/bin/fish-lsp" \
> +      --add-flags "$out/share/fish-lsp/out/cli.js"
> +
> +    installShellCompletion --cmd fish-lsp \
> +      --fish <($out/bin/fish-lsp complete --fish)

When cross compiling, we (the build platform) *might* not be able to run the final program (built for the host platform). This should be a conditional like this:
```suggestion
    ${lib.optionalString stdenv.buildPlatform.canExecute stdenv.hostPlatform ''
      installShellCompletion --cmd fish-lsp \
        --fish <($out/bin/fish-lsp complete --fish)
    ''}
```
