From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gancio service fixes
Date: Tue, 10 Sep 2024 10:32:09 +0000
Message-ID: <340782.rc1751699432@nixpkgs.nixlore.dev>
In-Reply-To: <340782.rc1751596951@nixpkgs.nixlore.dev>
References: <340782@nixpkgs.nixlore.dev> <340782.rc1751596951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340782#discussion_r1751699432
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -222,8 +225,19 @@ in
> [...]
> +        # Set permission so that nginx can use gancio socket
> +        # (gancio/nuxt does not support systemd socket activation)
> +        postStart = ''
> +          until [ -S ${cfg.settings.server.socket} ]; do
> +            echo Waiting for ${cfg.settings.server.socket}
> +            sleep 1
> +          done
> +          chmod 0660 ${cfg.settings.server.socket}

Okay, going from 0600 to 0660 isn't as much ground for concern. Consider adding a small comment
