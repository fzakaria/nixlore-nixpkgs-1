From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/kutt: init module
Date: Mon, 09 Jun 2025 22:48:52 +0000
Message-ID: <415055.rc2136619254@nixpkgs.nixlore.dev>
In-Reply-To: <415055.patch.a3ea2d87e74c@nixpkgs.nixlore.dev>
References: <415055@nixpkgs.nixlore.dev> <415055.patch.a3ea2d87e74c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415055#discussion_r2136619254
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kutt.nix b/nixos/modules/services/web-apps/kutt.nix
> @@ -0,0 +1,194 @@
> [...]
> +        "network.target"
> +        "postgresql.service"
> +      ];
> +      wants = [ "postgresql.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      preStart = "${cfg.package}/bin/kutt-knex migrate:latest";
> +      script = "${cfg.package}/bin/kutt --production";

```suggestion
      preStart = "${lib.getExe' cfg.package "kutt-knex"} migrate:latest";
      script = "${lib.getExe cfg.package} --production";
```
