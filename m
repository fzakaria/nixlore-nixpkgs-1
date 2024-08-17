From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] _86Box: darwin support, add maintainer, derivation cleanup (`with lib;` and RFC format)
Date: Sat, 17 Aug 2024 15:26:07 +0000
Message-ID: <335384.rc1720792165@nixpkgs.nixlore.dev>
In-Reply-To: <335384.patch.a878e02e3775@nixpkgs.nixlore.dev>
References: <335384@nixpkgs.nixlore.dev> <335384.patch.a878e02e3775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335384#discussion_r1720792165
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -42,27 +42,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      pcre2
> +      jack2
> +      libpcap
> +      libslirp
> +      qt5.qtbase
> +      qt5.qttools
> +    ]
> +    ++ lib.optional stdenv.isLinux alsa-lib

This should fix the build failure on x86_64-darwin. You’ll also need to add `darwin` to the package’s arguments. This can be dropped once https://discourse.nixos.org/t/on-the-future-of-darwin-sdks-or-how-you-can-stop-worrying-and-put-the-sdk-in-build-inputs/50574 lands.

```suggestion
    ++ lib.optional stdenv.isLinux alsa-lib
    ++ lib.optional stdenv.isDarwin darwin.apple_sdk_11_0.libs.xpc
```
