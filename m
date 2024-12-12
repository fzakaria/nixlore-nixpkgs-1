From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastapi-dls: init
Date: Thu, 12 Dec 2024 04:49:59 +0000
Message-ID: <358647.rc1881377978@nixpkgs.nixlore.dev>
In-Reply-To: <358647.rc1880035161@nixpkgs.nixlore.dev>
References: <358647@nixpkgs.nixlore.dev> <358647.rc1880035161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358647#discussion_r1881377978
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fastapi-dls.nix b/nixos/modules/services/misc/fastapi-dls.nix
> @@ -0,0 +1,133 @@
> [...]
> +      openFirewall = lib.mkEnableOption "opening the firewall for `fastapi-dls`";
> +    };
> +  };
> +
> +  ##### implementation
> +  config =
> +    let
> +      envFile = pkgs.writeText "fastapi-dls.env" ''

Switched to `systemd.services.fastapi-dls.environment` but I'm not sure how this is more extensible.
