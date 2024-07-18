From: "solardiz" <solardiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: john: Missing AVX2 support
Date: Thu, 18 Jul 2024 18:34:48 +0000
Message-ID: <328226.c2237245672@nixpkgs.nixlore.dev>
In-Reply-To: <328226@nixpkgs.nixlore.dev>
References: <328226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328226#issuecomment-2237245672
X-GitHub-Login: solardiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also found [`README-DISTROS`](https://github.com/openwall/john/blob/bleeding-jumbo/doc/README-DISTROS) with some packaging advice.

Right. One thing to note from there is the `--enable-simd=` option. It's preferable over manually enabling SIMD extensions in CFLAGS (which Arch does), in part because those extensions must _not_ be enabled for a handful of object files with code running prior to CPU test and fallback occurring (we take care of that).
