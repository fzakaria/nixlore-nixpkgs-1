From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-copilot: add auto-updating
Date: Fri, 02 Aug 2024 20:51:45 +0000
Message-ID: <310681.rc1702308883@nixpkgs.nixlore.dev>
In-Reply-To: <310681.rc1597240118@nixpkgs.nixlore.dev>
References: <310681@nixpkgs.nixlore.dev> <310681.rc1597240118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310681#discussion_r1702308883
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

Well, if the idea of your script is to pick the previous line when the current line satisfies some condition  (namely, having the string "hash"), then you need a placeholder variable that saves that previous line.

Or, thinking in reverse:
- save the current line (`$0` in Awk lingo) in a variable, say `previousLine = $0`;
- Loop:
  - If the current line matches a regex, then you have the previous line to work
  - else, get back to loop

I will try to come with some code later.
