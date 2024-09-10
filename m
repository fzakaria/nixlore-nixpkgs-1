From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gancio service fixes
Date: Tue, 10 Sep 2024 10:23:38 +0000
Message-ID: <340782.rc1751687082@nixpkgs.nixlore.dev>
In-Reply-To: <340782.rc1751596951@nixpkgs.nixlore.dev>
References: <340782@nixpkgs.nixlore.dev> <340782.rc1751596951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340782#discussion_r1751687082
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

Also, from a quick search in Nuxt (the web framework used by gancio) github issues I did not see any mention of offering permission configuration for the unix socket. I don't have time to start such a feature request right now.
