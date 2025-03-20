From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scrutiny: use genJqSecretsReplacementSnippet
Date: Thu, 20 Mar 2025 11:48:38 +0000
Message-ID: <320672.rc2005448087@nixpkgs.nixlore.dev>
In-Reply-To: <320672.rc2005303670@nixpkgs.nixlore.dev>
References: <320672@nixpkgs.nixlore.dev> <320672.rc2005303670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320672#discussion_r2005448087
X-GitHub-Login: Moraxyc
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

According to [go.mod](https://github.com/AnalogJ/scrutiny/blob/a58f9445c13c314829dbe162cbb29c58dba2bbbc/go.mod#L74C2-L74C25), Scrutiny uses `gopkg.in/yaml.v2` version 2.4.0. As stated in [the doc](https://github.com/go-yaml/yaml/tree/v2.4.0#compatibility), this version supports most features of YAML 1.1 and 1.2. Although it does not strictly support YAML 1.2 like version 3, considering that the nixos-test has passed successfully, I believe there should be no issues.
