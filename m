From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Sun, 27 Jul 2025 09:46:01 +0000
Message-ID: <419337.rc2233888728@nixpkgs.nixlore.dev>
In-Reply-To: <419337.rc2228860846@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev> <419337.rc2228860846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#discussion_r2233888728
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

I've modified the patch to use commiter time instead of author. Author time is not monotonic and taking commiter time is consistent with `unstableGitUpdater`.

Still not a fan of duplicating the update logic in three places. What do you think about making the `pkgs/by-name/gn/gn/update.sh` script more generic and shelling out to it inside chromium and electron updaters for getting the hash and version?

cc electron maintainers: @yayayayaka @teutat3s @TomaSajt
