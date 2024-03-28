From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Thu, 28 Mar 2024 10:08:14 +0000
Message-ID: <296679.rc1542640329@nixpkgs.nixlore.dev>
In-Reply-To: <296679.patch.427bf67bed80@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev> <296679.patch.427bf67bed80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#discussion_r1542640329
X-GitHub-Login: Ramblurr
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

To fully start ocis in single-process mode this should be just `server` and not `server web` (as per [the docs](https://owncloud.dev/ocis/getting-started/)). As it stands only the web component is started, so OCIS isn't actually fully running.

This also means that we need to run `ocis init` somehow.. I have a suggestion for that see my main review comment.
