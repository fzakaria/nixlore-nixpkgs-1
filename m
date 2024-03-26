From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Tue, 26 Mar 2024 20:08:32 +0000
Message-ID: <296679.rc1540031107@nixpkgs.nixlore.dev>
In-Reply-To: <296679.rc1539945192@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev> <296679.rc1539945192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#discussion_r1540031107
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
> @@ -0,0 +1,133 @@
> [...]
> +          PROXY_HTTP_ADDR = "${cfg.address}:${toString cfg.port}";
> +          OCIS_URL = cfg.domain;
> +          OCIS_CONFIG_DIR = "${cfg.stateDir}/config";
> +          OCIS_BASE_DATA_PATH = cfg.stateDir;
> +        };
> +        serviceConfig = {
> +          Type = "simple";
> +          ExecStart = "${lib.Exe cfg.package} server";

I think this was a typo of `lib.getExe`.

`lib.getExe cfg.package` expands to `"${cfg.package}/bin/${cfg.package.meta.mainProgram}"`, and in this case `meta.mainProgram` should be set to `"ocis"`.

`meta.mainProgram` also controls which binary is used when you do `nix run nixpkgs#package`.
