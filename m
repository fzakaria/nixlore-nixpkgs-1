From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: explicitly set commit hash to "Nixpkgs"
Date: Wed, 18 Jun 2025 12:53:57 +0000
Message-ID: <417830.rc2154525816@nixpkgs.nixlore.dev>
In-Reply-To: <417830.patch.f2352c2c8ba7@nixpkgs.nixlore.dev>
References: <417830@nixpkgs.nixlore.dev> <417830.patch.f2352c2c8ba7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417830#discussion_r2154525816
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
> @@ -110,6 +110,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>          "-Wl,--pop-state"
>        ]
>      );
> +
> +    # Upstream recommends setting the commit hash manually when in a
> +    # build environment where the Git repository is unavailable.
> +    # See https://github.com/YaLTeR/niri/wiki/Packaging-niri#version-string
> +    NIRI_BUILD_COMMIT = "Nix";

```suggestion
    env.NIRI_BUILD_COMMIT = "Nix";
```
