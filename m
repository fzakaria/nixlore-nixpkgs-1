From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {babl,gegl}: fix cross compilation
Date: Sat, 04 Jan 2025 23:10:11 +0000
Message-ID: <367157.rc1903165589@nixpkgs.nixlore.dev>
In-Reply-To: <367157.patch.55766895aaf7@nixpkgs.nixlore.dev>
References: <367157@nixpkgs.nixlore.dev> <367157.patch.55766895aaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367157#discussion_r1903165589
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/babl/package.nix b/pkgs/by-name/ba/babl/package.nix
> @@ -44,15 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    ];
> +  mesonFlags = [
> +    (lib.mesonOption "prefix-dev" (placeholder "dev"))
> +    (lib.mesonBool "with-docs" true)
> +    (lib.mesonBool "enable-gir" true)
> +  ];
>  
>    postFixup = ''

Would be good to add a quick test in postFixup or somewhere else.
```
    # Check the proper files got generated
    cat $dev/lib/pkgconfig/babl-${lib.versions.majorMinor finalAttrs.version}.pc \
      $dev/share/vala/vapi/babl-${lib.versions.majorMinor finalAttrs.version}.{deps,vapi} > /dev/null
```
