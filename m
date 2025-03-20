From: "djgoku" <djgoku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin
Date: Thu, 20 Mar 2025 00:18:11 +0000
Message-ID: <391407.rc2004526824@nixpkgs.nixlore.dev>
In-Reply-To: <391407.rc2004519364@nixpkgs.nixlore.dev>
References: <391407@nixpkgs.nixlore.dev> <391407.rc2004519364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391407#discussion_r2004526824
X-GitHub-Login: djgoku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -460,10 +460,13 @@ mkDerivation (finalAttrs: {
> [...]
> -      # See https://github.com/NixOS/nixpkgs/issues/127902
> -      NIX_CFLAGS_COMPILE = "-include ${./macport_noescape_noop.h}";
> +    // {
> +      NIX_CFLAGS_COMPILE = lib.concatStrings [
> +        # Fixes intermittent segfaults when compiled with LLVM >= 7.0.
> +        # See https://github.com/NixOS/nixpkgs/issues/127902
> +        (lib.optionalString (variant == "macport") "-include ${./macport_noescape_noop.h}")
> +        (lib.optionalString stdenv.hostPlatform.isDarwin " -DFD_SETSIZE=10000 -DDARWIN_UNLIMITED_SELECT")

Updated as suggested!
