From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chafa: support avif, jxl and svg image formats; add zsh completion; split outputs
Date: Fri, 21 Mar 2025 10:51:34 +0000
Message-ID: <369630.rc2007328936@nixpkgs.nixlore.dev>
In-Reply-To: <369630.patch.d4cfe92add42@nixpkgs.nixlore.dev>
References: <369630@nixpkgs.nixlore.dev> <369630.patch.d4cfe92add42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369630#discussion_r2007328936
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/chafa/default.nix b/pkgs/tools/misc/chafa/default.nix
> @@ -27,22 +30,30 @@ stdenv.mkDerivation rec {
> [...]
> +    installShellFiles
>    ];
>  
> -  buildInputs = [
> -    glib
> -    imagemagick
> -  ] ++ lib.optional stdenv.hostPlatform.isDarwin Foundation;
> +  buildInputs = [ glib ] ++ lib.optional stdenv.hostPlatform.isDarwin Foundation;

```suggestion
  buildInputs = [ glib ];
```
This is now provided by `stdenv` and can be omitted.
