From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sat, 25 Nov 2023 01:39:56 +0000
Message-ID: <269551.rc1404700860@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1404201784@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1404201784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1404700860
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/stub-ld.nix b/nixos/modules/config/stub-ld.nix
> @@ -0,0 +1,81 @@
> [...]
> +         and usually works, but isn't a particularly good long-term solution.
> +    '';
> +
> +    inherit (pkgs.stdenv) system;
> +
> +    libDir = if elem system [ "x86_64-linux" "mips64-linux" "powerpc64le-linux" ]
> +             then "lib64"
> +             else "lib";

It is a somewhat odd property for nixpkgs to be keeping track of, because it's not a matter of how nix programs behave on those systems, just how *other* distros behave. Still, you may be right.

I'm not even sure how to add a property to the system attrset (I'm sure I can figure it out), or how to access it reliably if I did (less sure I can figure that out), though. Using `pkgs.hostPlatform` made ofborg fail to eval earlier, making me switch to `pkgs.stdenv.system`, even though I *think* that's the build system in cross-compiling cases, which isn't what I want. :-/ EDIT: It isn't. It's the host system. the stdenv code sets it twice, once before the derivation keyword, and once after, and I missed the second one. Also tested it.
