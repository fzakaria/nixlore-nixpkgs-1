From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-copilot: add auto-updating
Date: Thu, 23 May 2024 11:10:49 +0000
Message-ID: <310681.rc1611486442@nixpkgs.nixlore.dev>
In-Reply-To: <310681.rc1597240118@nixpkgs.nixlore.dev>
References: <310681@nixpkgs.nixlore.dev> <310681.rc1597240118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310681#discussion_r1611486442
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

To make this more reviewable (so it would hopefully merge), here is an explanation on what does this do

- `-r`, `-E` - --regexp-extended
- `-z` - separate lines by NUL characters
- `-i` - edit files in place

---

- `$1` looks for architecture on the previous line ($1 is the first argument)
- `[^\n]*\n[^\n]*` is from stackoverflow answer linked in the comment, it just selects everything until next line
- `hash = )\"` - on the next line, we look for a hash, `)` closes capture group with architecture line
- `sha256-.{44}` - hash starts with `sha256-` and 44 random characters (/44 dots in regex)
- `\";@` then it is the end of the line, and we proceed to replace part
- `\1` - capture group one, this is architecture line plus everything until `"sha256`
- `\"$2\"` - second argument, which is hash from nix-prefetch
- `;@` end of the sed expression
