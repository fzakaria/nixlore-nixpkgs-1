From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pixivfe: init
Date: Mon, 27 Jan 2025 13:11:16 +0000
Message-ID: <308720.rc1930505447@nixpkgs.nixlore.dev>
In-Reply-To: <308720.patch.7ca9329720c3@nixpkgs.nixlore.dev>
References: <308720@nixpkgs.nixlore.dev> <308720.patch.7ca9329720c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308720#discussion_r1930505447
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pixivfe.nix b/nixos/modules/services/web-apps/pixivfe.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +          See https://pixivfe-docs.pages.dev/hosting/configuration-options/ for more information.
> +        '';
> +      }
> +      {
> +        assertion = (cfg.EnvironmentFile == null) -> (cfg.settings ? token);
> +        message = ''
> +          `services.pixivfe.settings.token` must be set for PixivFE to run.

This should be a secret in a secure location
