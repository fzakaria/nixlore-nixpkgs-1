From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 2.3.0
Date: Tue, 20 May 2025 10:00:51 +0000
Message-ID: <404891.rc2097553262@nixpkgs.nixlore.dev>
In-Reply-To: <404891.patch.b504cc1362f6@nixpkgs.nixlore.dev>
References: <404891@nixpkgs.nixlore.dev> <404891.patch.b504cc1362f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404891#discussion_r2097553262
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.nix b/nixos/modules/services/web-apps/opencloud.nix
> @@ -0,0 +1,206 @@
> [...]
> +      services.opencloud = {
> +        description = "OpenCloud - a secure and private way to store, access, and share your files";
> +        after = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        environment = {
> +          PROXY_HTTP_ADDR = "${cfg.address}:${toString cfg.port}";
> +          OC_URL = cfg.url;
> +          OC_CONFIG_DIR = if (cfg.configDir == null) then "${cfg.stateDir}/config" else cfg.configDir;

```suggestion
          OC_CONFIG_DIR = cfg.configDir;
```
