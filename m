From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glitchtip: add nginx options
Date: Sun, 13 Jul 2025 22:04:14 +0000
Message-ID: <421466.rc2203537429@nixpkgs.nixlore.dev>
In-Reply-To: <421466.patch.d3044f8b449a@nixpkgs.nixlore.dev>
References: <421466@nixpkgs.nixlore.dev> <421466.patch.d3044f8b449a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421466#discussion_r2203537429
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glitchtip.nix b/nixos/modules/services/web-apps/glitchtip.nix
> @@ -154,37 +178,37 @@ in
> [...]
> +        (lib.mkIf (!cfg.nginx.createLocally) [
> +          "--bind=${cfg.listenAddress}:${toString cfg.port}"
> +        ])
> +        (lib.mkIf cfg.nginx.createLocally [
> +          "--bind=/run/glitchtip/glitchtip.sock"
> +          "--keep-alive=65"
> +        ])
> +      ];

does this have any advantage over a simple `if ... then ... else ...`?
