From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vwifi: init at 6.3-unstable-2025-02-04
Date: Mon, 10 Feb 2025 06:23:50 +0000
Message-ID: <375260.rc1948455421@nixpkgs.nixlore.dev>
In-Reply-To: <375260.rc1948443311@nixpkgs.nixlore.dev>
References: <375260@nixpkgs.nixlore.dev> <375260.rc1948443311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375260#discussion_r1948455421
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vw/vwifi/package.nix b/pkgs/by-name/vw/vwifi/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    "PREFIX=$(out)"
> +    "DESTDIR=$(out)"
> +    "BINDIR=$(out)/bin"
> +    "MANDIR=$(out)/share/man/man1"
> +  ];
> +
> +  env = {
> +    NIX_CFLAGS_COMPILE = "-I${libnl.dev}/include/libnl3";

In #380819 I was able to just change all the := in the Makefile to ?= and then we can just give up NIX_CFLAGS_COMPILE (which new code shouldn't use).
