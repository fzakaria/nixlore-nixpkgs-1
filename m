From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.gmailr: fix build
Date: Mon, 26 Feb 2024 21:01:39 +0000
Message-ID: <291430.rc1503292538@nixpkgs.nixlore.dev>
In-Reply-To: <291430.rc1501900028@nixpkgs.nixlore.dev>
References: <291430@nixpkgs.nixlore.dev> <291430.rc1501900028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291430#discussion_r1503292538
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1000,6 +1000,10 @@ let
>        preConfigure = "patchShebangs configure";
>      });
>  
> +    gmailr = old.gmailr.overrideAttrs (attrs: {
> +      preConfigure = "patchShebangs configure";

Consistency with the Nixpkgs ecosystem.

Nixpkgs stdenv is structured in a sequence of steps called phases:

https://nixos.org/manual/nixpkgs/stable/#chap-stdenv

As the manual preconizes, the default `phases` should not be modified, because _it is easy to miss some important functionality hidden in some of the less obviously needed phases_.

https://nixos.org/manual/nixpkgs/stable/#ssec-controlling-phases

Therefore we can work with the assumption that each phase is reserved for a certain task.

`patchPhase` deals with changes on the source code - from applying `.patch` files to sed&awk-powered modifications.

`configurePhase` deals with configuring the source tree.

That being said, `patchShebangs` is more appropriate to the patch phase.
