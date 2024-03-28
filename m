From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Thu, 28 Mar 2024 12:33:51 +0000
Message-ID: <296679.rc1542880643@nixpkgs.nixlore.dev>
In-Reply-To: <296679.rc1542640329@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev> <296679.rc1542640329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#discussion_r1542880643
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

oops, I think this was a leftover from a debug session, fixed.
