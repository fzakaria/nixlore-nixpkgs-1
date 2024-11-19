From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: fix port conflict on metrics endpoint
Date: Tue, 19 Nov 2024 12:07:07 +0000
Message-ID: <357105.rc1848232209@nixpkgs.nixlore.dev>
In-Reply-To: <357105.patch.bfc160a84c63@nixpkgs.nixlore.dev>
References: <357105@nixpkgs.nixlore.dev> <357105.patch.bfc160a84c63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357105#discussion_r1848232209
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/signal.nix b/nixos/modules/services/networking/netbird/signal.nix
> @@ -59,19 +75,21 @@ in
> [...]
> +            # Log to stdout
> +            "--log-file"
> +            "console"
> +            # Log level
> +            "--log-level"
> +            cfg.logLevel
> +          ]
> +          ++ cfg.extraOptions;

I think you have to do brackets around this as the call has higher precedence.
