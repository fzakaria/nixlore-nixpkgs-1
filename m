From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix locale fallback on non-nixos systems
Date: Mon, 21 Apr 2025 15:07:44 +0000
Message-ID: <347965.c2818705983@nixpkgs.nixlore.dev>
In-Reply-To: <347965@nixpkgs.nixlore.dev>
References: <347965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347965#issuecomment-2818705983
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know at least Red Hat based systems do not install `locale-archive` by default, but you can install it if you want. If you install it, it is in `/usr/lib/locale/locale-archive` and would work well with this patch. The problem is that not everyone has it installed, so Nix packages will still fail to use locales on the system.

A few things I've thought of:
  * One can set `LOCPATH` to support `/usr/lib/locale` *and* `$out/lib/locale`. This doesn't work with setuid binaries, however. Those require wrappers anyway and we might be able to fix it in the wrapper.
  * One can set `COMPLOCALEDIR` (`make` flag `complocaledir=/usr/lib/locale`) at build time to modify *only* the location where locales are found. This, however, gets rid of *any* fallback in `$out`, so if this path is missing, you lose all locale support. This would probably break Nix builds unless `/usr/lib/locale` was mounted or a setup-hook configured `LOCALE_ARCHIVE` for every build.
  
Speaking of this, `LOCPATH` is only respected for non-setuid binaries. Is this behavior being respected for our patched-in `LOCALE_ARCHIVE` env variable too?
