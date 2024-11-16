From: "sun617" <sun617@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clash-verge: add serviceMode; delete tunMode
Date: Sat, 16 Nov 2024 08:47:33 +0000
Message-ID: <344659.rc1844939024@nixpkgs.nixlore.dev>
In-Reply-To: <344659@nixpkgs.nixlore.dev>
References: <344659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344659#discussion_r1844939024
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
> @@ -37,11 +37,14 @@
> [...]
> -        source = "${lib.getExe cfg.package}";
> +      systemd.services.clash-verge = lib.mkIf cfg.serviceModule {
> +        enable = true;
> +        Restart = "on-failure";
> +        description = "Clash Verge Service Mode";
> +        serviceConfig = {
> +          ExecStart = "${cfg.package}/bin/clash-verge-service";
> +        };

```suggestion
        description = "Clash Verge Service Mode";
        serviceConfig = {
          ExecStart = "${cfg.package}/bin/clash-verge-service";
          Restart = "on-failure";
        };
```
