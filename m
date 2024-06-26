From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tigerjython: init at 2.39
Date: Wed, 26 Jun 2024 10:14:24 +0000
Message-ID: <316431.rc1654535451@nixpkgs.nixlore.dev>
In-Reply-To: <316431.patch.79fea538ea51@nixpkgs.nixlore.dev>
References: <316431@nixpkgs.nixlore.dev> <316431.patch.79fea538ea51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316431#discussion_r1654535451
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tigerjython/package.nix b/pkgs/by-name/ti/tigerjython/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  icon = fetchurl {
> +    # In case tigerjython/tjinstall becomes unavailable, use this url - see comment for src in MkDerivation
> +    #url = "https://web.archive.org/web/20240623120114/https://raw.githubusercontent.com/tigerjython/tjinstall/master/tjlogo64.png";
> +    url = "https://raw.githubusercontent.com/tigerjython/tjinstall/611c56d4e765731883656a5c4b71209d72b5ab74/tjlogo64.png";
> +    hash = "sha256-tw3uDWLtcMHYmN6JGsEvVKLgI09v5DF27V2+OF9Z5tA=";
> +  };
> +in
> +stdenv.mkDerivation (finalAttrs: {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
Doing this removes the C/C++ toolchain from being available in the build environment.
This *might* prevent some unnecessary rebuilds.
However, usually, if `gcc` changes, almost everything else gets rebuilt, so this probably doesn't help that much.
