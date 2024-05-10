From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-copilot: add auto-updating
Date: Fri, 10 May 2024 21:20:38 +0000
Message-ID: <310681.rc1597240118@nixpkgs.nixlore.dev>
In-Reply-To: <310681.patch.158a39089b46@nixpkgs.nixlore.dev>
References: <310681@nixpkgs.nixlore.dev> <310681.patch.158a39089b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310681#discussion_r1597240118
X-GitHub-Login: PerchunPak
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

Sorry for this monstrosity
