From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vwifi: init at 6.3-unstable-2025-02-04
Date: Mon, 27 Jan 2025 08:29:10 +0000
Message-ID: <375260.rc1930136609@nixpkgs.nixlore.dev>
In-Reply-To: <375260.patch.3c86adfe01cc@nixpkgs.nixlore.dev>
References: <375260@nixpkgs.nixlore.dev> <375260.patch.3c86adfe01cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375260#discussion_r1930136609
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vw/vwifi/package.nix b/pkgs/by-name/vw/vwifi/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "PREFIX=$(out)"
> +    "DESTDIR=$(out)"
> +    "BINDIR=$(out)/bin"
> +    "MANDIR=$(out)/share/man/man1"
> +  ];
> +
> +  env = {
> +    NIX_CFLAGS_COMPILE = toString ([ "-I${libnl.dev}/include/libnl3" ]);

```suggestion
    NIX_CFLAGS_COMPILE = "-I${libnl.dev}/include/libnl3";
```
