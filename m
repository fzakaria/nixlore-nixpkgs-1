From: "lmeunier" <lmeunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opentrack: 2022.3.0 -> 2023.3.0
Date: Sun, 20 Oct 2024 15:05:00 +0000
Message-ID: <349971.rc1807866993@nixpkgs.nixlore.dev>
In-Reply-To: <349971.rc1807736694@nixpkgs.nixlore.dev>
References: <349971@nixpkgs.nixlore.dev> <349971.rc1807736694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349971#discussion_r1807866993
X-GitHub-Login: lmeunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/opentrack/default.nix b/pkgs/applications/misc/opentrack/default.nix
> @@ -36,18 +37,26 @@ in
> [...]
>  
> -    nativeBuildInputs = [cmake pkg-config ninja copyDesktopItems];
> +    patches = [
> +      # https://github.com/opentrack/opentrack/pull/1754
> +      ./0001-fix-wine-no-wrapper.patch
> +    ];
> +
> +    nativeBuildInputs = [cmake pkg-config ninja copyDesktopItems wine64];

Yes, as the `wine64` package is only available for x86_64, this package is now limited to x86_64 platform.

I added the `meta.platforms` information.
```nix
meta = with lib; {
  ...
  platforms = platforms.x86_64;
};
```

What are our options to have a multi-platform package? I don't know if it's possible to keep this package free of `wine64` and have a new package with wine support (or have a specific build to enable wine support only on x86_64).
