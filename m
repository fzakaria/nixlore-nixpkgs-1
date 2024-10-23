From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opentrack: 2022.3.0 -> 2023.3.0
Date: Wed, 23 Oct 2024 08:04:26 +0000
Message-ID: <349971.rc1812128337@nixpkgs.nixlore.dev>
In-Reply-To: <349971.rc1807736694@nixpkgs.nixlore.dev>
References: <349971@nixpkgs.nixlore.dev> <349971.rc1807736694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349971#discussion_r1812128337
X-GitHub-Login: zaninime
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

> this package is now limited to x86_64 platform

This is obviously not great as users on other platforms wouldn't be able to use it anymore. Luckily there's a solution:

`[ ...other deps ] ++ lib.optionals stdenv.targetPlatform.isx86_64 [ wine64 ]`

Also, are you sure this is a build dependency only, and not runtime? In the second case, it would go under `buildInputs`.
