From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Thu, 24 Jul 2025 19:42:05 +0000
Message-ID: <419337.rc2229428269@nixpkgs.nixlore.dev>
In-Reply-To: <419337.rc2228860846@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev> <419337.rc2228860846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#discussion_r2229428269
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
> @@ -1,10 +1,82 @@
> [...]
> +  ninja,
> +  python3,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gn";
> +  version = "0-unstable-2025-05-21";
> +  revNum = 2237;

This was my first instinct as well but I changed my mind when I noticed that it would also impact chromium and electron. I would prefer it to be part of the src but this would require duplicating the `postFetch` script in `pkgs/applications/networking/browsers/chromium/update.mjs` and `pkgs/development/tools/electron/update.py`. I can do it but keeping it in sync in 3 places seems to be error prone which is why I opted to do it this way.

What do you think? Is there a way to avoid the duplication that I'm missing? Is the more accurate `rev` worth the effort of maintaining duplicated code?
