From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] gn: modernize; add marcin-serwin and emilylange to maintainers; 0-unstable-2025-04-28 -> 0-unstable-2025-06-19
Date: Thu, 24 Jul 2025 15:09:27 +0000
Message-ID: <419337.rc2228808120@nixpkgs.nixlore.dev>
In-Reply-To: <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
References: <419337@nixpkgs.nixlore.dev> <419337.patch.28cefc6266c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419337#discussion_r2228808120
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
> @@ -1,10 +1,82 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gn";
> +  version = "0-unstable-2025-05-21";
> +  revNum = 2237;
> +  revShort = builtins.substring 0 7 finalAttrs.src.rev;
> +
> +  src = fetchgit {
> +    # Note: The TAR-Archives (+archive/${rev}.tar.gz) are not deterministic!

I don't think this comment is accurate. I am aware that you did not write it, but I feel like we should remove it.
The history of this line goes all the way back to a1b4bfe34f8ed53b6e19dd6e7a70b7326e3e4646 and I am confident this was a misunderstanding back then.

It is true that those `tar.gz` returned by Gitiles aren't bit-to-bit reproducible, but we wouldn't be using `fetchurl`.

`fetchFromGitiles` uses `fetchzip`, just like `fetchFromGitHub` and is perfectly deterministic.

This should be using `fetchFromGitiles` unless we make proper use of `fetchgit` by having a `postFetch` that does `git describe --match initial-commit`, which would allow us to get rid of setting `revNum` by hand.
(More on that in another review comment)
