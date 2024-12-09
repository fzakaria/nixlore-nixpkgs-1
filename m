From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add warning for configuration file copy in flake systems
Date: Mon, 09 Dec 2024 15:21:38 +0000
Message-ID: <363021.rc1876183536@nixpkgs.nixlore.dev>
In-Reply-To: <363021.patch.78e20633d9df@nixpkgs.nixlore.dev>
References: <363021@nixpkgs.nixlore.dev> <363021.patch.78e20633d9df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363021#discussion_r1876183536
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -135,11 +135,10 @@ in
> [...]
> -        (usually {file}`/etc/nixos/configuration.nix`)
> -        and links it from the resulting system
> -        (getting to {file}`/run/current-system/configuration.nix`).
> -        Note that only this single file is copied, even if it imports others.
> +         If enabled, this option copies the NixOS
> +         configuration file (usually {file} = /etc/nixos/configuration.nix) and symlinks it from the resulting system {{file} to /run/current-system/configuration.nix}
> +         Note: that only this single file is copied, even if it import others.
> +         Warning: This feature cannot be used when the system is configured as a flake.

I think this should be `by a flake` since a system is not a flake.
