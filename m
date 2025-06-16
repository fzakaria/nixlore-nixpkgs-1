From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tlsrpt-reporter: init at 0.5.0
Date: Mon, 16 Jun 2025 16:30:42 +0000
Message-ID: <415483.rc2150414802@nixpkgs.nixlore.dev>
In-Reply-To: <415483.rc2150395252@nixpkgs.nixlore.dev>
References: <415483@nixpkgs.nixlore.dev> <415483.rc2150395252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415483#discussion_r2150414802
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/tlsrpt.nix b/nixos/modules/services/mail/tlsrpt.nix
> @@ -0,0 +1,324 @@
> [...]
> +              default = "/var/lib/tlsrpt/reportd.sqlite";
> +              description = ''
> +                Path to the sqlite database.
> +              '';
> +            };
> +
> +            fetchers = mkOption {
> +              type = types.str;

I think what's a bit nicer is a `listof str` and a transform in `apply`.

Edit: But pkgs.formats.ini does not account for the resulting type, so meh.
