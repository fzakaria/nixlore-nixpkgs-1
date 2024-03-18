From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Avoid top-level `with` in `pkgs/build-support`
Date: Mon, 18 Mar 2024 15:44:16 +0000
Message-ID: <295946.rc1528809617@nixpkgs.nixlore.dev>
In-Reply-To: <295946.rc1527187174@nixpkgs.nixlore.dev>
References: <295946@nixpkgs.nixlore.dev> <295946.rc1527187174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295946#discussion_r1528809617
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/coq/default.nix b/pkgs/build-support/coq/default.nix
> @@ -1,10 +1,33 @@
>  { lib, stdenv, coqPackages, coq, which, fetchzip }@args:
> -let lib = import ./extra-lib.nix {inherit (args) lib;}; in
> -with builtins; with lib;
> +
>  let
> +  lib = import ./extra-lib.nix {
> +    inherit (args) lib;

Funny -- that's exactly what I started with, then moved to this to imitate the previous naming.

In a very real sense, since `extra-lib` uses `recursiveUpdate lib`, this _is_ the nixpkgs lib, just with some updates. I'm not a fan of the pattern, since it means that there's two things going under the same name, but it appears to be the way the Coq section of nixpkgs wants to do things.

If I do the transformation from `lib` to `extra-lib`, every use of `lib` below here needs to change to `extra-lib`. In my eyes, that motivates keeping the overlapping name.
