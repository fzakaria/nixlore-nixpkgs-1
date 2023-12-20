From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mympd: init
Date: Wed, 20 Dec 2023 22:00:04 +0000
Message-ID: <275281.rc1433225883@nixpkgs.nixlore.dev>
In-Reply-To: <275281.rc1432688022@nixpkgs.nixlore.dev>
References: <275281@nixpkgs.nixlore.dev> <275281.rc1432688022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275281#discussion_r1433225883
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mympd.nix b/nixos/modules/services/audio/mympd.nix
> @@ -0,0 +1,83 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    services.mympd.config = {
> +      http_port = cfg.port;
> +      ssl = cfg.ssl;
> +    };

If you move the port option into the proposed RFC42 `settings` then it will show up on [search.nixos.org](https://search.nixos.org).  examples: 

* https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=services.xonotic
* https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=services.grafana.settings.server.http_port
