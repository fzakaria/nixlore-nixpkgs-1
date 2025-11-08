From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: 2.6.0 -> 2.6.6; add darwin support; modernize
Date: Sat, 08 Nov 2025 12:36:30 +0000
Message-ID: <332358.rc2506889844@nixpkgs.nixlore.dev>
In-Reply-To: <332358.patch.526f5a1c0c9a@nixpkgs.nixlore.dev>
References: <332358@nixpkgs.nixlore.dev> <332358.patch.526f5a1c0c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332358#discussion_r2506889844
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcv-rack/package.nix b/pkgs/by-name/vc/vcv-rack/package.nix
> @@ -225,8 +282,17 @@ stdenv.mkDerivation rec {
> [...]
>      ];
>  
> +  postBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    # To be able to use enableParallelBuilding = true
> +    # the dist target needs run after the buildPhase as
> +    # it depends on the all and plugin targets.
> +    make "SED=sed -i" dist
> +  '';

```suggestion
  # To be able to use enableParallelBuilding = true
  # the dist target needs run after the buildPhase as
  # it depends on the all and plugin targets.
  postBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
    make "SED=sed -i" dist
  '';
```
Nit: we tend to prefer having comments outside of nix strings. It allows to change them without triggering rebuilds.
