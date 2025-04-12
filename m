From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] black-hole-solver: migrate to by-name, fix cross
Date: Sat, 12 Apr 2025 10:48:00 +0000
Message-ID: <397056.rc2040630763@nixpkgs.nixlore.dev>
In-Reply-To: <397056.patch.e12c51a047bc@nixpkgs.nixlore.dev>
References: <397056@nixpkgs.nixlore.dev> <397056.patch.e12c51a047bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397056#discussion_r2040630763
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/black-hole-solver/package.nix b/pkgs/by-name/bl/black-hole-solver/package.nix
> @@ -21,24 +20,23 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [
>      cmake
> -    perl
> +    (buildPackages.perl.withPackages (ps: [ ps.PathTiny ]))

```suggestion
    (perl.withPackages (ps: [ ps.PathTiny ]))
```

I guess this should be sufficient because packages in `nativeBuildInputs` are chosen `pkgsBuildHost` in slicing?

Or you want this?

```
  depsBuildBuild = [
    (perl.withPackages (ps: [ ps.PathTiny ]))
  ];
```
