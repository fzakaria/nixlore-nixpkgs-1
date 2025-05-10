From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: fix mount regression
Date: Sat, 10 May 2025 17:48:30 +0000
Message-ID: <405952.rc2083256380@nixpkgs.nixlore.dev>
In-Reply-To: <405952.patch.724e4993e316@nixpkgs.nixlore.dev>
References: <405952@nixpkgs.nixlore.dev> <405952.patch.724e4993e316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405952#discussion_r2083256380
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -48,6 +48,11 @@ stdenv.mkDerivation rec {
>        ./rtcwake-search-PATH-for-shutdown.patch
>        # https://github.com/util-linux/util-linux/pull/3013
>        ./fix-darwin-build.patch
> +      # fixes https://github.com/util-linux/util-linux/issues/3474
> +      (builtins.fetchurl {

We don't use builtins.fetchurl inside Nixpkgs, and fetching patches from GitHub commits without going through fetchpatch(2) is non-reproducible in any case.  We would need to include the patch file in Nixpkgs like the other patches here.
