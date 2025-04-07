From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librespot: add withMDNS + withDNS-SD arguments
Date: Mon, 07 Apr 2025 21:10:36 +0000
Message-ID: <396637.rc2032013964@nixpkgs.nixlore.dev>
In-Reply-To: <396637.patch.fa56896456dd@nixpkgs.nixlore.dev>
References: <396637@nixpkgs.nixlore.dev> <396637.patch.fa56896456dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396637#discussion_r2032013964
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/librespot/default.nix b/pkgs/applications/audio/librespot/default.nix
> @@ -44,13 +46,15 @@ rustPlatform.buildRustPackage rec {
>    buildInputs =
>      [ openssl ]
>      ++ lib.optional withALSA alsa-lib
> -    ++ lib.optional withAvahi avahi-compat

When building with `withAvahi`, the build runs fine without `avahi-compat` but breaks when missing with `withDNS-SD=true;`. This also reflects the documentation of `librespot`:

https://github.com/librespot-org/librespot/blob/dev/COMPILING.md#zeroconf-library-dependencies
