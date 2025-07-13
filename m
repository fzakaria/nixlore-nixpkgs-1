From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/glitchtip: add nginx options
Date: Sun, 13 Jul 2025 22:20:42 +0000
Message-ID: <421466.rc2203542690@nixpkgs.nixlore.dev>
In-Reply-To: <421466.patch.d3044f8b449a@nixpkgs.nixlore.dev>
References: <421466@nixpkgs.nixlore.dev> <421466.patch.d3044f8b449a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421466#discussion_r2203542690
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glitchtip.nix b/nixos/modules/services/web-apps/glitchtip.nix
> @@ -255,6 +294,30 @@ in
> [...]
> +        ListenStream = "/run/glitchtip/glitchtip.sock";
> +        SocketUser = "nginx";
> +      };
> +    };
> +
> +    services.nginx = lib.mkIf cfg.nginx.createLocally {
> +      enable = true;
> +      upstreams.glitchtip.servers."unix:/run/glitchtip/glitchtip.sock" = { };

is there a reason to create an `upstream` if it's used only once and no other options are set?
