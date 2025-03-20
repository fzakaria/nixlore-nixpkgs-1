From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scrutiny: use genJqSecretsReplacementSnippet
Date: Thu, 20 Mar 2025 10:47:27 +0000
Message-ID: <320672.rc2005303670@nixpkgs.nixlore.dev>
In-Reply-To: <320672.patch.eca4c6ea1911@nixpkgs.nixlore.dev>
References: <320672@nixpkgs.nixlore.dev> <320672.patch.eca4c6ea1911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320672#discussion_r2005303670
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny.nix b/nixos/modules/services/monitoring/scrutiny.nix
> @@ -177,6 +180,11 @@ in
>            SCRUTINY_WEB_DATABASE_LOCATION = "/var/lib/scrutiny/scrutiny.db";
>            SCRUTINY_WEB_SRC_FRONTEND_PATH = "${cfg.package}/share/scrutiny";
>          };
> +        preStart = ''
> +          ${genJqSecretsReplacementSnippet cfg.settings "/etc/scrutiny/config.json"}
> +          cat /etc/scrutiny/config.json | ${getExe pkgs.yj} -r > /etc/scrutiny/config.yaml
> +          rm /etc/scrutiny/config.json

Is this `json -> yaml` necessary?  IIRC, yaml is a superset of json, which means a yaml parser can parse a json file.
