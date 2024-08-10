From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] userborn: init at 0.1.0
Date: Sat, 10 Aug 2024 19:55:25 +0000
Message-ID: <332719.rc1712700355@nixpkgs.nixlore.dev>
In-Reply-To: <332719.patch.4620067d79ee@nixpkgs.nixlore.dev>
References: <332719@nixpkgs.nixlore.dev> <332719.patch.4620067d79ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332719#discussion_r1712700355
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -0,0 +1,174 @@
> [...]
> +      shell = utils.toShellPath opts.shell;
> +    }) config.users.users;
> +  };
> +
> +  userbornConfigJson = pkgs.writeText "userborn.json" (builtins.toJSON userbornConfig);
> +
> +  immutableEtc = config.system.etc.overlay.enable && !config.system.etc.overlay.mutable;
> +  passwordFilesLocation = if immutableEtc then cfg.immutablePasswordFilesLocation else "/etc";

I think that there may be other reasons to want to store these files outside of /etc, even if /etc is mutable. Like for instance when /etc is on a tmpfs.

Maybe we should just have an option that specifies the location to store the files at, that defaults to /etc, and we add an assertion to make sure that if /etc is immutable, the location is not /etc.

I think the current option is a bit too restrictive because the only way to have the files stored elsewhere is to also have etc.overlay enabled and set to immutable.
