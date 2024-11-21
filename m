From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Thu, 21 Nov 2024 16:50:21 +0000
Message-ID: <357830.rc1852508826@nixpkgs.nixlore.dev>
In-Reply-To: <357830.rc1852365590@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.rc1852365590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1852508826
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -0,0 +1,178 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.etc."omnom/config.yml".source = pkgs.writers.writeYAML "omnom-config.yml" cfg.settings;
> +
> +    services.omnom.settings = {
> +      app.debug = lib.mkDefault cfg.debug;
> +      storage.type = lib.mkDefault "fs";

It was originally an option, but I removed it because `fs` is currently [the only variant](https://github.com/asciimoo/omnom/blob/dbf40c9c50b74335286faea7c5070bba11dced83/storage/storage.go#L33-L35) for the storage type, so I don't think it's that useful for users.
