From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Thu, 28 Mar 2024 12:34:40 +0000
Message-ID: <296679.rc1542881878@nixpkgs.nixlore.dev>
In-Reply-To: <296679.rc1542640329@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev> <296679.rc1542640329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#discussion_r1542881878
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
> @@ -0,0 +1,154 @@
> [...]
> +          PROXY_HTTP_ADDR = "${cfg.address}:${toString cfg.port}";
> +          OCIS_URL = cfg.domain;
> +          OCIS_CONFIG_DIR = "${cfg.stateDir}/config";
> +          OCIS_BASE_DATA_PATH = cfg.stateDir;
> +        } // cfg.settings;
> +        serviceConfig = {
> +          Type = "simple";
> +          ExecStart = "${lib.getExe cfg.package} server web";

Not sure on manual or automated `ocis init`, see the other, longer reply.
