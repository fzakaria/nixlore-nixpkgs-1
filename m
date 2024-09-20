From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] way-shell: init package and module
Date: Fri, 20 Sep 2024 07:53:42 +0000
Message-ID: <343051.rc1768158441@nixpkgs.nixlore.dev>
In-Reply-To: <343051.patch.ecef73cbbb6b@nixpkgs.nixlore.dev>
References: <343051@nixpkgs.nixlore.dev> <343051.patch.ecef73cbbb6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343051#discussion_r1768158441
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/way-shell.nix b/nixos/modules/programs/way-shell.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +    package = lib.mkPackageOption pkgs "way-shell" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    services.upower.enable = true;

Is this module a work-in-progress?
