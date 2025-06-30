From: "WheelsForReals" <WheelsForReals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parallel-launcher: init at 8.2.0
Date: Mon, 30 Jun 2025 19:35:49 +0000
Message-ID: <405452.rc2175762067@nixpkgs.nixlore.dev>
In-Reply-To: <405452.rc2173716315@nixpkgs.nixlore.dev>
References: <405452@nixpkgs.nixlore.dev> <405452.rc2173716315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405452#discussion_r2175762067
X-GitHub-Login: WheelsForReals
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

Fair point! I had thought about this too. I've addressed this concern in the most recent changes.
