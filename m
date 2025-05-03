From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rsync: init module
Date: Sat, 03 May 2025 14:02:45 +0000
Message-ID: <403759.rc2072401771@nixpkgs.nixlore.dev>
In-Reply-To: <403759.rc2072332866@nixpkgs.nixlore.dev>
References: <403759@nixpkgs.nixlore.dev> <403759.rc2072332866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403759#discussion_r2072401771
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rsync.nix b/nixos/modules/services/misc/rsync.nix
> @@ -0,0 +1,153 @@
> [...]
> +let
> +  cfg = config.services.rsync;
> +  inherit (lib) types;
> +  inherit (utils.systemdUtils.unitOptions) unitOption;
> +in
> +{
> +  options.services.rsync = {
> +    package = lib.mkPackageOption pkgs "rsync" { };

That makes sense. I left it out just to stay consistent with similar modules like `services.borgbackup` or `services.restic`. I could definitely add an `enable` option here, but if I do, it would make sense to consider doing the same for those other modules down the line.
