From: "trzpiot" <trzpiot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logseq-webapp: init; logseq-webapp: init at 0.10.3
Date: Sat, 30 Dec 2023 08:53:00 +0000
Message-ID: <273532.rc1438517494@nixpkgs.nixlore.dev>
In-Reply-To: <273532.rc1438459789@nixpkgs.nixlore.dev>
References: <273532@nixpkgs.nixlore.dev> <273532.rc1438459789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273532#discussion_r1438517494
X-GitHub-Login: trzpiot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/logseq-webapp.nix b/nixos/modules/services/web-apps/logseq-webapp.nix
> @@ -0,0 +1,35 @@
> [...]
> +      '';
> +    };
> +
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    services.caddy = {

There are a few services that use Caddy (e.g. [WordPress](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-apps/wordpress.nix#L358) and [DokuWiki](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-apps/dokuwiki.nix#L424)), but usually configurable as an alternative via the options.
