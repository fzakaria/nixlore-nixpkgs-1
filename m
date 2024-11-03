From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: fix darwin extension `.App` -> `.app`
Date: Sun, 03 Nov 2024 11:13:16 +0000
Message-ID: <353221.rc1826957795@nixpkgs.nixlore.dev>
In-Reply-To: <353221.patch.6fde6162a2da@nixpkgs.nixlore.dev>
References: <353221@nixpkgs.nixlore.dev> <353221.patch.6fde6162a2da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353221#discussion_r1826957795
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
> @@ -125,7 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
>      ''
>      + lib.optionalString stdenv.hostPlatform.isDarwin ''
>        mkdir -p $out/{Applications,bin}
> -      mv dist/mac*/Vesktop.App $out/Applications
> +      mv dist/mac*/Vesktop.app $out/Applications

Does this work because of the case-insensitive filesystem?

To me, a more correct way would be this as it wouldn't infer the filename based on the source directory:

```suggestion
      mv dist/mac*/Vesktop.app $out/Applications/Vesktop.app
```
