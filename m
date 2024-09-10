From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gancio service fixes
Date: Tue, 10 Sep 2024 09:50:16 +0000
Message-ID: <340782.rc1751637739@nixpkgs.nixlore.dev>
In-Reply-To: <340782.rc1751596951@nixpkgs.nixlore.dev>
References: <340782@nixpkgs.nixlore.dev> <340782.rc1751596951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340782#discussion_r1751637739
X-GitHub-Login: jbgi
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

The socket is created with `0600` permission. I guess using `UMask` would make other gancio created files (mostly only uploaded images) a little more accessible than necessary, ie. writable by nginx. Probably not a big deal when using postgres, maybe more if using sqlite (but unlikely to be used in production).
