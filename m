From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-copilot: add auto-updating
Date: Tue, 30 Jul 2024 00:54:58 +0000
Message-ID: <310681.rc1696135037@nixpkgs.nixlore.dev>
In-Reply-To: <310681.rc1597240118@nixpkgs.nixlore.dev>
References: <310681@nixpkgs.nixlore.dev> <310681.rc1597240118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310681#discussion_r1696135037
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-copilot/update.sh b/pkgs/by-name/gh/gh-copilot/update.sh
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchurl { url = \"$URL\"; };
> +}
> +"
> +}
> +
> +replace_sha() {
> +  # https://stackoverflow.com/a/38470458/22235705
> +  sed -rziE "s@($1[^\n]*\n[^\n]*hash = )\"sha256-.{44}\";@\1\"$2\";@" "$NIX_DRV"

Instead of doing such a scary script that abuses of GNU extensions, why not the good old awk?
