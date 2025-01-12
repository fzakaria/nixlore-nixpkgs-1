From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/zipline: init module
Date: Sun, 12 Jan 2025 20:49:13 +0000
Message-ID: <370878.rc1912534164@nixpkgs.nixlore.dev>
In-Reply-To: <370878.rc1912486516@nixpkgs.nixlore.dev>
References: <370878@nixpkgs.nixlore.dev> <370878.rc1912486516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370878#discussion_r1912534164
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/zipline.nix b/nixos/modules/services/web-apps/zipline.nix
> @@ -0,0 +1,112 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.zipline.settings = {
> +      CORE_DATABASE_URL = lib.mkIf cfg.database.createLocally "postgresql://zipline@localhost/zipline?host=/run/postgresql";
> +      DATASOURCE_LOCAL_DIRECTORY = lib.mkDefault "/var/lib/zipline/uploads";

I don't think so. `/var/lib/zipline` is already created by systemd (via `StateDirectory`) and zipline is the owner of this directory
