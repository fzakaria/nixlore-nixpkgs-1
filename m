From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gancio service fixes
Date: Tue, 10 Sep 2024 09:24:00 +0000
Message-ID: <340782.rc1751596951@nixpkgs.nixlore.dev>
In-Reply-To: <340782.patch.3a33b6c3a846@nixpkgs.nixlore.dev>
References: <340782@nixpkgs.nixlore.dev> <340782.patch.3a33b6c3a846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340782#discussion_r1751596951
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

Just curious, does this mean there's a small time window where the socket might be `0666`? Has there been any discussion upstream about setting socket permissions using their own configuration? Or maybe it would be possible for us to do it through systemd's `UMask` option (unless it messes up any other permissions)?
