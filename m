From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lact: init
Date: Thu, 29 May 2025 14:07:58 +0000
Message-ID: <411707.rc2114057365@nixpkgs.nixlore.dev>
In-Reply-To: <411707.patch.304aa966b1b5@nixpkgs.nixlore.dev>
References: <411707@nixpkgs.nixlore.dev> <411707.patch.304aa966b1b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411707#discussion_r2114057365
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lact.nix b/nixos/modules/services/hardware/lact.nix
> @@ -0,0 +1,39 @@
> [...]
> +    package = lib.mkPackageOption pkgs "lact" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +    systemd.packages = [ cfg.package ];
> +
> +    systemd.services.lactd = {

No exec directive ? How does this daemon is supposed to be started?
