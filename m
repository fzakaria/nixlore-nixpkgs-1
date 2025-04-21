From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix locale fallback on non-nixos systems
Date: Mon, 21 Apr 2025 14:40:36 +0000
Message-ID: <347965.c2818611886@nixpkgs.nixlore.dev>
In-Reply-To: <347965@nixpkgs.nixlore.dev>
References: <347965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347965#issuecomment-2818611886
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. That falls back to `$out/lib/locale` if `/usr/lib/locale/locale-archive` is missing, which is better than nothing, but a far cry from using all the system-managed locales installed in `/usr/lib/locale`. `locale-archive` is completely optional and many systems don't install it. So falling back to `$out` in that case means Nix packages won't support the locales that are installed on those systems.
