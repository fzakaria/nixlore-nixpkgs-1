From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokyonight-gtk-theme: 0-unstable-2024-06-27 -> 0-unstable-2024-07-22
Date: Sat, 13 Jul 2024 10:00:46 +0000
Message-ID: <326675.rc1676799828@nixpkgs.nixlore.dev>
In-Reply-To: <326675.patch.e2bc2e525685@nixpkgs.nixlore.dev>
References: <326675@nixpkgs.nixlore.dev> <326675.patch.e2bc2e525685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326675#discussion_r1676799828
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tokyonight-gtk-theme/package.nix b/pkgs/by-name/to/tokyonight-gtk-theme/package.nix
> @@ -45,7 +81,15 @@ stdenvNoCC.mkDerivation {
> [...]
> +    ${lib.optionalString (colorVariants != []) "-c " + toString colorVariants} \
> +    ${lib.optionalString (sizeVariants != []) "-s " + toString sizeVariants} \
> +    ${lib.optionalString (themeVariants != []) "-t " + toString themeVariants} \
> +    ${lib.optionalString (tweakVersions != []) "--tweaks " + toString tweakVersions} \
> +    -d "$out/share/themes"
> +    cd ../icons
> +    ${lib.optionalString (iconVariants != []) "mkdir -p $out/share/icons"}
> +    ${lib.optionalString (iconVariants != []) "cp -a Tokyonight-" + toString iconVariants + " $out/share/icons/"}

```suggestion
    ${lib.optionalString (iconVariants != []) "cp -a " + toString (map (v: "Tokyonight-${v}" iconVariants)) + " $out/share/icons/"}
```

Otherwise this fails with multiple `iconVariants`.
