From: "Jdogzz" <Jdogzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.paperless: add extra files OCR
Date: Sat, 03 May 2025 16:40:51 +0000
Message-ID: <396946.rc2072426671@nixpkgs.nixlore.dev>
In-Reply-To: <396946.rc2072425966@nixpkgs.nixlore.dev>
References: <396946@nixpkgs.nixlore.dev> <396946.rc2072425966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396946#discussion_r2072426671
X-GitHub-Login: Jdogzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -571,6 +585,17 @@ in
>              gid = config.ids.gids.paperless;
>            };
>          };
> +
> +        services.gotenberg = lib.mkIf cfg.configureTika {
> +          enable = true;
> +          chromium.disableJavascript = true;
> +          extraArgs = [ "--chromium-allow-list=file:///tmp/.*" ];

Good points, the link has now been added as a comment.
