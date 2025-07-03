From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar-lyric: init at 0.10.0
Date: Thu, 03 Jul 2025 19:36:38 +0000
Message-ID: <422096.rc2183625430@nixpkgs.nixlore.dev>
In-Reply-To: <422096.rc2183033895@nixpkgs.nixlore.dev>
References: <422096@nixpkgs.nixlore.dev> <422096.rc2183033895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422096#discussion_r2183625430
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar-lyric/package.nix b/pkgs/by-name/wa/waybar-lyric/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-glY0W/fB57pYrAhIxYSnkJBmqeN6vy0cwrS71CnKeK4=";
> +  };
> +
> +  # Vendor hash for Go dependencies
> +  vendorHash = "sha256-DBtSC+ePl6dvHqB10FyeojnYoT3mmsWAnbs/lZLibl8=";
> +
> +  # Disable tests

If it's failing to create a cache directory, that probably means it is trying to write to `~/.cache`

Usually we can avoid this by setting `export XDG_CACHE_HOME=$(mktemp -d)` in `preCheck`. If it doesn't support xdg, you can also make all of HOME writable using `writableTmpDirAsHomeHook`.

This is mentioned in a few places throughout the nixpkgs manual, but not in much detail. E.g. "common issues" under https://nixos.org/manual/nixpkgs/stable/#automatic-tests

EDIT: I see this is also discussed here https://github.com/NixOS/nixpkgs/pull/422096#discussion_r2183150220
