From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-desktop: fix build failure
Date: Wed, 20 Nov 2024 07:14:21 +0000
Message-ID: <357482.rc1849673299@nixpkgs.nixlore.dev>
In-Reply-To: <357482.patch.7d6d354a1535@nixpkgs.nixlore.dev>
References: <357482@nixpkgs.nixlore.dev> <357482.patch.7d6d354a1535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357482#discussion_r1849673299
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
> @@ -47,13 +48,14 @@ rustPlatform.buildRustPackage rec {
> [...]
> +        --replace-warn '"cd cinny && npm run build"' '""'
>      ''
> +    # TODO: Add back in system tray support
>      + lib.optionalString stdenv.hostPlatform.isLinux ''
> -      substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
> -        --replace "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
> +      #substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
> +      #  --replace-warn "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"

```suggestion
```
It'd be better to remove this
