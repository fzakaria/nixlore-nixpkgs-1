From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Sat, 01 Mar 2025 13:48:39 +0000
Message-ID: <386013.rc1976423289@nixpkgs.nixlore.dev>
In-Reply-To: <386013.patch.5da710d274e7@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.patch.5da710d274e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1976423289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glitchtip.nix b/nixos/modules/services/web-apps/glitchtip.nix
> @@ -0,0 +1,283 @@
> [...]
> +            "network.target"
> +            "redis-glitchtip.service"
> +            "postgresql.service"
> +          ];
> +          wantedBy = [ "multi-user.target" ];
> +
> +          preStart = ''
> +            ln -sf ${manage} /var/lib/glitchtip/glitchtip-manage

We want the manage cli in the global PATH like we have for nextcloud or mastodon. Also if we did this, we should use tmpfiles
