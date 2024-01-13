From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] autoconf: 2.71 -> 2.72
Date: Sat, 13 Jan 2024 23:11:19 +0000
Message-ID: <276343.rc1451619149@nixpkgs.nixlore.dev>
In-Reply-To: <276343.rc1451616677@nixpkgs.nixlore.dev>
References: <276343@nixpkgs.nixlore.dev> <276343.rc1451616677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276343#discussion_r1451619149
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/autoconf/2.71.nix b/pkgs/development/tools/misc/autoconf/2.71.nix
> @@ -0,0 +1,69 @@
> +{ lib, stdenv, fetchurl, m4, perl, texinfo }:

I personally find it slightly easier to reason about the packages when they don't reuse parts of their implementation. A few pros from the top of my head:
- deletion becomes just file (or directory) deletion
- package update touches a single version, makes it easier to reason about the impact for packages that are stdenv dependencies
- change history in `default.nix` is linear and does not get cluttered by occasional backports to older versions
- ofborg gets sad to assign reviewers until `pos` attributes (and extra pending fixes: https://github.com/NixOS/nixpkgs/pull/276892 ) are applied

It feels to me like `autoconf` does not contain much code to share and does not expect much churn in previous versions.

But if deduplication is a strong requirement I can try to reshuffle things a bit.
