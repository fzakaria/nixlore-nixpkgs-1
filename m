From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgudev: fix build on musl
Date: Sun, 04 Feb 2024 14:24:05 +0000
Message-ID: <286244.rc1477331360@nixpkgs.nixlore.dev>
In-Reply-To: <286244.patch.6fab94b1cc77@nixpkgs.nixlore.dev>
References: <286244@nixpkgs.nixlore.dev> <286244.patch.6fab94b1cc77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286244#discussion_r1477331360
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
> @@ -25,6 +25,15 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-YSZqsa/J1z28YKiyr3PpnS/f9H2ZVE0IV2Dk+mZ7XdE=";
>    };
>  
> +  patches = lib.optionals stdenv.hostPlatform.isMusl [
> +    ./libgudev-disable-test-double.patch # disable a tests that requires a correct implementation of locales
> +  ];

What if we took the [patch](https://gitlab.gnome.org/GNOME/libgudev/-/merge_requests/31) I sent upstream that skips this on musl but runs it otherwise?  Then we could just unconditionally apply it.
