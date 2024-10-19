From: "agbrooks" <agbrooks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcl-9_0,tk-9_0: init
Date: Sat, 19 Oct 2024 02:00:50 +0000
Message-ID: <344852.rc1807152972@nixpkgs.nixlore.dev>
In-Reply-To: <344852.patch.6ae6cbedad66@nixpkgs.nixlore.dev>
References: <344852@nixpkgs.nixlore.dev> <344852.patch.6ae6cbedad66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344852#discussion_r1807152972
X-GitHub-Login: agbrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
> @@ -24,17 +24,39 @@ let
> [...]
>          # Note: using $out instead of $man to prevent a runtime dependency on $man.
>          "--mandir=${placeholder "out"}/share/man"
> +      ] ++ lib.optionals (lib.versionOlder version "9.0") [
>          "--enable-man-symlinks"
>          # Don't install tzdata because NixOS already has a more up-to-date copy.
>          "--with-tzdata=no"
> +      ] ++ lib.optionals (lib.versionAtLeast version "9.0") [
> +        # By default, tcl libraries get zipped and embedded into libtcl*.so,

This is a very helpful comment. Thank you for adding it!
