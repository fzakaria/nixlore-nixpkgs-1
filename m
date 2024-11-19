From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: fix port conflict on metrics endpoint
Date: Tue, 19 Nov 2024 20:18:38 +0000
Message-ID: <357105.rc1849006195@nixpkgs.nixlore.dev>
In-Reply-To: <357105.rc1848319574@nixpkgs.nixlore.dev>
References: <357105@nixpkgs.nixlore.dev> <357105.rc1848319574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357105#discussion_r1849006195
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/signal.nix b/nixos/modules/services/networking/netbird/signal.nix
> @@ -59,19 +75,21 @@ in
> [...]
> +            "run"
> +            # Port to listen on
> +            "--port"
> +            cfg.port
> +            # Log to stdout
> +            "--log-file"
> +            "console"
> +            # Log level

Any particular reason to remove the comments? I didn't touch them since the intent was for this to be a small, simple fix focused on the port clash, but I'm open to removing them if needed.
