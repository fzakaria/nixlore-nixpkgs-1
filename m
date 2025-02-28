From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd: Fix packaging issues
Date: Fri, 28 Feb 2025 15:17:12 +0000
Message-ID: <385790.rc1975582767@nixpkgs.nixlore.dev>
In-Reply-To: <385790.patch.3c7045c28ab1@nixpkgs.nixlore.dev>
References: <385790@nixpkgs.nixlore.dev> <385790.patch.3c7045c28ab1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385790#discussion_r1975582767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openttd/default.nix b/pkgs/games/openttd/default.nix
> @@ -123,27 +116,22 @@ stdenv.mkDerivation rec {
> [...]
>      ${lib.optionalString withOpenSFX ''
> -      cp ${opensfx}/*.tar $out/share/games/openttd/data
> +      cp ${opensfx}/*.tar $out/share/games/openttd/baseset
>      ''}
>  
> -    mkdir $out/share/games/openttd/baseset/openmsx
> -
>      ${lib.optionalString withOpenMSX ''

```suggestion
  '' + lib.optionalString withOpenMSX ''
```
