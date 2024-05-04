From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grist-core: init at 1.1.13
Date: Sat, 04 May 2024 12:48:59 +0000
Message-ID: <305019.rc1589980947@nixpkgs.nixlore.dev>
In-Reply-To: <305019.patch.f92f2e3aa84b@nixpkgs.nixlore.dev>
References: <305019@nixpkgs.nixlore.dev> <305019.patch.f92f2e3aa84b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305019#discussion_r1589980947
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grist-core.nix b/nixos/modules/services/web-apps/grist-core.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +      serviceConfig = {
> +        RuntimeDirectory = "grist-core";
> +        StateDirectory = "grist-core";
> +        Restart = "always";
> +        ExecStart = "${pkgs.nodejs}/bin/node ${pkgs.grist-core}/_build/stubs/app/server/server.js";
> +        DynamicUser = true;
> +

```suggestion

EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
```
