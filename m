From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst-full: Typst environment with a full set of Typst packages
Date: Tue, 09 Sep 2025 09:59:13 +0000
Message-ID: <421686.rc2332852197@nixpkgs.nixlore.dev>
In-Reply-To: <421686.patch.e972634fcde1@nixpkgs.nixlore.dev>
References: <421686@nixpkgs.nixlore.dev> <421686.patch.e972634fcde1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421686#discussion_r2332852197
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst-full/package.nix b/pkgs/by-name/ty/typst-full/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out
> +    cp -r ${typstFull}/* $out/

```suggestion
    ln -s ${typstFull} $out
```
If `overrideAttrs` can’t be used, how about using `ln -s` here instead?
