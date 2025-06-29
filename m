From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parallel-launcher: init at 8.2.0
Date: Sun, 29 Jun 2025 10:52:46 +0000
Message-ID: <405452.rc2173716315@nixpkgs.nixlore.dev>
In-Reply-To: <405452.patch.52e82b0b04df@nixpkgs.nixlore.dev>
References: <405452@nixpkgs.nixlore.dev> <405452.patch.52e82b0b04df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405452#discussion_r2173716315
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parallel-launcher/parallel-n64-next.nix b/pkgs/by-name/pa/parallel-launcher/parallel-n64-next.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pkg-config,
> +  libretro,
> +}:
> +let
> +  # Converts a version string like x.y.z to vx.y-z
> +  reformatVersion = v: "v${lib.versions.majorMinor v}-${lib.versions.patch v}";
> +in
> +libretro.parallel-n64.overrideAttrs (

Instead of overriding an existing derivation I recommend instead you to use `libretro.mkLibretroCore` and create your own derivation.

The reason for that is that since those are based on different source code (albeit a fork) it may mean that in future a change in `parallel-n64` will break this derivation. Also as the maintainer of `libretro` cores I don't want the responsibility to keep looking at non-leaf packages.
