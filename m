From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {babl,gegl}: fix cross compilation
Date: Sat, 04 Jan 2025 23:11:19 +0000
Message-ID: <367157.rc1903165719@nixpkgs.nixlore.dev>
In-Reply-To: <367157.patch.55766895aaf7@nixpkgs.nixlore.dev>
References: <367157@nixpkgs.nixlore.dev> <367157.patch.55766895aaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367157#discussion_r1903165719
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/babl/package.nix b/pkgs/by-name/ba/babl/package.nix
> @@ -31,6 +31,17 @@ stdenv.mkDerivation (finalAttrs: {
>      ./dev-prefix.patch
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace meson.build \
> +      --replace-fail "dependency('vapigen'," "dependency('vapigen', native: true,"

```suggestion
    substituteInPlace meson.build \
      --replace-fail "dependency('vapigen'," "find_program('vapigen', native: true,"
```
Would allow you to avoid putting a pkg-config in depsBuildBuild. Unless there is a reason to use `dependency` here.
