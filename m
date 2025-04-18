From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix locale fallback on non-nixos systems
Date: Fri, 18 Apr 2025 17:20:25 +0000
Message-ID: <347965.c2815880213@nixpkgs.nixlore.dev>
In-Reply-To: <347965@nixpkgs.nixlore.dev>
References: <347965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347965#issuecomment-2815880213
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some systems don't install `/usr/lib/locale/locale-archive` but do have `/usr/lib/locale` populated with various locales. It seems we should not only test for the existence of `/usr/lib/locale/locale-archive`, but also `/usr/lib/locale` and use that as a fallback before finally giving up and using the built-in minimal set.
