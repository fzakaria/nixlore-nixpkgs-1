From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pingvin-share: init at 0.29.0
Date: Sun, 25 Feb 2024 17:36:08 +0000
Message-ID: <287565.rc1501864803@nixpkgs.nixlore.dev>
In-Reply-To: <287565.patch.924437f5de26@nixpkgs.nixlore.dev>
References: <287565@nixpkgs.nixlore.dev> <287565.patch.924437f5de26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287565#discussion_r1501864803
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pingvin-share.nix b/nixos/modules/services/web-apps/pingvin-share.nix
> @@ -0,0 +1,208 @@
> [...]
> +        prisma-engines
> +      ];
> +
> +      script = ''
> +        cd ${cfg.backend.package}
> +        prisma migrate deploy
> +        prisma db seed
> +        ts-node dist/src/main

I think something like this should work right?
- `serviceConfig.WorkingDirectory = cfg.backend.package`
- `serviceConfig.ExecStart = "${cfg.backend.package}/bin/ts-node start"`
- setup script in `preStart`

We don't want `bash` to be the process systemd monitors.
