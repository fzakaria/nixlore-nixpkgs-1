From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] opentabletdriver: 0.6.4.0 -> 0.6.4.0-unstable-2024-11-25
Date: Sat, 30 Nov 2024 13:57:39 +0000
Message-ID: <360389.rc1864262563@nixpkgs.nixlore.dev>
In-Reply-To: <360389.patch.f3739b3e2318@nixpkgs.nixlore.dev>
References: <360389@nixpkgs.nixlore.dev> <360389.patch.f3739b3e2318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360389#discussion_r1864262563
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentabletdriver/package.nix b/pkgs/by-name/op/opentabletdriver/package.nix
> @@ -94,10 +103,10 @@ buildDotnetModule rec {
>  
>      install -Dm644 $src/OpenTabletDriver.UX/Assets/otd.png -t $out/share/pixmaps
>  
> +    # Generate udev rules from source
> +    export OTD_CONFIGURATIONS="$src/OpenTabletDriver.Configurations/Configurations"

Can you explain why is this needed? A similar line is already in `generate-rules.sh` and `70-opentabletdriver.rules` doesn't change with/without this.
