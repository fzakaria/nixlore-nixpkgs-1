From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Thu, 24 Jul 2025 15:30:10 +0000
Message-ID: <419337.rc2228860846@nixpkgs.nixlore.dev>
In-Reply-To: <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev> <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#discussion_r2228860846
X-GitHub-Login: emilylange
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

This is one of the cases where one might want a `postFetch` in `fetchgit` that runs the `git describe --match initial-commit` once and stores it as part of a file.

It would at least make this value less error-prone and accurate.
But it would also make it harder for this to be used in conditionals like done in <https://github.com/NixOS/nixpkgs/pull/419048/commits/a4a1a0c1348c410c39542b7bd6b7e73793f42e80>.
Though we could and probably should use `version` for those conditionals anyway. I should just to make my usage of `gn.overrideAttrs` for `chromium` and `electron-source` less cursed.

What do you think? Do you prefer this as is, or would you be fine with having that as part of the src FOD which can then be `cat`ed in the actual derivation?
