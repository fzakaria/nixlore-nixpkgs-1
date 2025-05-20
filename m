From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 2.3.0
Date: Tue, 20 May 2025 13:40:24 +0000
Message-ID: <404891.rc2098006671@nixpkgs.nixlore.dev>
In-Reply-To: <404891.patch.b504cc1362f6@nixpkgs.nixlore.dev>
References: <404891@nixpkgs.nixlore.dev> <404891.patch.b504cc1362f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404891#discussion_r2098006671
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.nix b/nixos/modules/services/web-apps/opencloud.nix
> @@ -0,0 +1,206 @@
> [...]
> +          OC_CONFIG_DIR = if (cfg.configDir == null) then "${cfg.stateDir}/config" else cfg.configDir;
> +          OC_BASE_DATA_PATH = cfg.stateDir;
> +          WEB_ASSET_CORE_PATH = "${cfg.webPackage}";
> +          IDP_ASSET_PATH = "${cfg.idpWebPackage}/assets";
> +        } // cfg.environment;
> +        serviceConfig = {
> +          Type = "simple";
> +          ExecStart = "${lib.getExe cfg.package} server";

```suggestion
          ExecStart = lib.getExe cfg.package "server";
```
