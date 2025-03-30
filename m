From: "juuyokka" <juuyokka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-macport: 29.4 -> 30.1
Date: Sun, 30 Mar 2025 17:18:33 +0000
Message-ID: <393512.rc2020204313@nixpkgs.nixlore.dev>
In-Reply-To: <393512.rc2020046991@nixpkgs.nixlore.dev>
References: <393512@nixpkgs.nixlore.dev> <393512.rc2020046991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393512#discussion_r2020204313
X-GitHub-Login: juuyokka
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

I have reverted this in favor of #389689.
