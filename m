From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson.setupHook: Add timeout-multiplier
Date: Sat, 16 Nov 2024 22:38:20 +0000
Message-ID: <356589.rc1845252802@nixpkgs.nixlore.dev>
In-Reply-To: <356589.patch.54522e10d558@nixpkgs.nixlore.dev>
References: <356589@nixpkgs.nixlore.dev> <356589.patch.54522e10d558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356589#discussion_r1845252802
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/setup-hook.sh b/pkgs/by-name/me/meson/setup-hook.sh
> @@ -54,6 +54,10 @@ mesonCheckPhase() {
>      local flagsArray=()
>      concatTo flagsArray mesonCheckFlags mesonCheckFlagsArray
>  
> +    if [ -z "${dontAddTimeoutMultiplier:-}" ]; then
> +        flagsArray+=("--timeout-multiplier=10")

Arbitary number

```
pkgs/by-name/p1/p11-kit/package.nix
65:    "--timeout-multiplier=0"

pkgs/by-name/ti/tinysparql/package.nix
160:        --timeout-multiplier 0 \

pkgs/by-name/fo/folks/package.nix
95:    "--timeout-multiplier" "4"

pkgs/by-name/li/libsecret/package.nix
108:      meson test --print-errorlogs --timeout-multiplier 0

pkgs/by-name/me/meson/setup-hook.sh
58:        flagsArray+=("--timeout-multiplier=10")

pkgs/development/libraries/gstreamer/rs/default.nix
244:  mesonCheckFlags = [ "--verbose" "--timeout-multiplier" "12" ];

pkgs/development/libraries/gupnp/1.6.nix
56:    "--timeout-multiplier" "2"
```

I suppose it could also be 0 to take just use the global timeout?
