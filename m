From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Thu, 28 Mar 2024 12:37:08 +0000
Message-ID: <296679.rc1542885355@nixpkgs.nixlore.dev>
In-Reply-To: <296679.rc1542784187@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev> <296679.rc1542784187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#discussion_r1542885355
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
> @@ -0,0 +1,154 @@
> [...]
> +        wantedBy = [ "multi-user.target" ];
> +        environment = {
> +          PROXY_HTTP_ADDR = "${cfg.address}:${toString cfg.port}";
> +          OCIS_URL = cfg.domain;
> +          OCIS_CONFIG_DIR = "${cfg.stateDir}/config";
> +          OCIS_BASE_DATA_PATH = cfg.stateDir;
> +        } // cfg.settings;
> +        serviceConfig = {

yeah, I'll need to read more on this. See other reply, it might take me some time, so if you have something more ready, we can use that :)
