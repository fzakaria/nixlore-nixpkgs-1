From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin
Date: Thu, 20 Mar 2025 00:12:39 +0000
Message-ID: <391407.rc2004519364@nixpkgs.nixlore.dev>
In-Reply-To: <391407.patch.6a9b3389607f@nixpkgs.nixlore.dev>
References: <391407@nixpkgs.nixlore.dev> <391407.patch.6a9b3389607f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391407#discussion_r2004519364
X-GitHub-Login: jian-lin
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

If the above suggestion is applied, this space is not necessary.
```suggestion
        (lib.optionalString stdenv.hostPlatform.isDarwin "-DFD_SETSIZE=10000 -DDARWIN_UNLIMITED_SELECT")
```
