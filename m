From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quakejs: init at 0-unstable-2019-03-26
Date: Mon, 23 Sep 2024 09:19:54 +0000
Message-ID: <338177.rc1771039792@nixpkgs.nixlore.dev>
In-Reply-To: <338177.patch.c00de7b2ac35@nixpkgs.nixlore.dev>
References: <338177@nixpkgs.nixlore.dev> <338177.patch.c00de7b2ac35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338177#discussion_r1771039792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/quakejs.nix b/nixos/modules/services/web-servers/quakejs.nix
> @@ -0,0 +1,207 @@
> [...]
> +
> +  };
> +
> +  config = {
> +
> +    systemd.services.quakejs-ds = mkIf (cfg.dedicated-server.enable) {
> +      description = "Dedicated server for QuakeJS";
> +      environment = mkIf (cfg.eula) { EULAACCEPTED = "true"; };

```suggestion
      environment = mkIf cfg.eula { QUAKEJS_ACCEPT_EULA = "true"; };
```
