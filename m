From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix locale fallback on non-nixos systems
Date: Thu, 13 Feb 2025 12:17:21 +0000
Message-ID: <347965.c2656426599@nixpkgs.nixlore.dev>
In-Reply-To: <347965@nixpkgs.nixlore.dev>
References: <347965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347965#issuecomment-2656426599
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that I am wrong, ubuntu just doesn't put `C.UTF8` into the `locale-archive` ever.  It instead has it exploded to  `/usr/lib/locale/C.utf8`. Glibc will search `<glibc_root>/lib/locale` for locales it does not find in the archive, but preferring the ones in the archive if they are there.

We should actually do the same here.

How nixpkgs installs C.utf8:
https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/development/libraries/glibc/default.nix#L121-L122

How debian installs C.utf8
https://salsa.debian.org/glibc-team/glibc/-/blob/sid/debian/rules?ref_type=heads#L217

This seems like a easy change to make.
