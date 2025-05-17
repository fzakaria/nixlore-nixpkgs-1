From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Sat, 17 May 2025 15:48:02 +0000
Message-ID: <406725.rc2094152812@nixpkgs.nixlore.dev>
In-Reply-To: <406725.patch.f65e0d1c5f59@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.patch.f65e0d1c5f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2094152812
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,99 @@
> [...]
> +    package = lib.mkPackageOption pkgs "nordvpn" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    users.groups.nordvpn = { };
> +
> +    users.users.nordvpn = {

I see that the user and group `nordvpn` are hardcoded. Don't you think we should let the end-user decide which user and group to set? Perhaps you should create two new config options `user` and `group` with their default value set to `nordvpn`.
