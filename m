From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpick: fix build with boost 1.86.0.
Date: Sat, 18 Jan 2025 16:04:31 +0000
Message-ID: <371989.rc1921097830@nixpkgs.nixlore.dev>
In-Reply-To: <371989.patch.2f194c456a58@nixpkgs.nixlore.dev>
References: <371989@nixpkgs.nixlore.dev> <371989.patch.2f194c456a58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371989#discussion_r1921097830
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpick/package.nix b/pkgs/by-name/gp/gpick/package.nix
> @@ -28,7 +27,12 @@ stdenv.mkDerivation rec {
> [...]
> -      url = "https://raw.githubusercontent.com/archlinux/svntogit-community/1d53a9aace4bb60300e52458bb1577d248cb87cd/trunk/buildfix.diff";
> +      url = "https://patch-diff.githubusercontent.com/raw/thezbyg/gpick/pull/227.patch";
> +      hash = "sha256-qYspUctvlPMEK/c2hMUxYc5EYdG//CBcN2PluTtXiFc=";
> +    })
> +
> +    (fetchpatch {
> +      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/gpick/-/raw/0.3-2/buildfix.diff";
>        hash = "sha256-DnRU90VPyFhLYTk4GPJoiVYadJgtYgjMS4MLgmpYLP0=";

Perhaps this no-op url move should be done in a different commit?
