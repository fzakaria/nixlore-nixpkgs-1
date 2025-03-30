From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-macport: 29.4 -> 30.1
Date: Sun, 30 Mar 2025 02:06:06 +0000
Message-ID: <393512.rc2020046991@nixpkgs.nixlore.dev>
In-Reply-To: <393512.patch.c1db941fdba4@nixpkgs.nixlore.dev>
References: <393512@nixpkgs.nixlore.dev> <393512.patch.c1db941fdba4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393512#discussion_r2020046991
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -179,39 +164,29 @@ mkDerivation (finalAttrs: {
> [...]
> +                "${lib.getBin stdenv.cc.cc}/bin"
> +                "${lib.getBin stdenv.cc.bintools}/bin"
> +                "${lib.getBin stdenv.cc.bintools.bintools}/bin"
> +              ]
> +              ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +                # The linker needs to know where to find libSystem on Darwin.
> +                "${apple-sdk_14.sdkroot}/usr/lib"
> +              ]

It does not seem necessary to remove only part of code related to 28 and 29 in this PR.

I think it is better to remove all related code at once like what https://github.com/NixOS/nixpkgs/pull/389689 does.  It is also fine to keep related code for a while.
