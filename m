From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] i3: fix and reenable the testsuite
Date: Tue, 12 Mar 2024 08:18:54 +0000
Message-ID: <294809.rc1521030159@nixpkgs.nixlore.dev>
In-Reply-To: <294809.rc1520487444@nixpkgs.nixlore.dev>
References: <294809@nixpkgs.nixlore.dev> <294809.rc1520487444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294809#discussion_r1521030159
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
> @@ -29,27 +29,41 @@ stdenv.mkDerivation rec {
> [...]
> -  # Tests have been failing (at least for some people in some cases)
> -  # and have been disabled until someone wants to fix them. Some
> -  # initial digging uncovers that the tests call out to `git`, which
> -  # they shouldn't, and then even once that's fixed have some
> -  # perl-related errors later on. For more, see
> -  # https://github.com/NixOS/nixpkgs/issues/7957
> -  doCheck = false; # stdenv.hostPlatform.system == "x86_64-linux";
> +  doCheck = stdenv.hostPlatform.system == "x86_64-linux";

Pushed some new commits to enable testing on all Linux platforms (the `xvfb-run` package, which is required for running the testsuite, is Linux-only since #123097).  Also tried to avoid the related evaluation errors on Darwin (apparently someone cared about building `i3` on OS X back in #6135, but currently the build fails at the evaluation step because of the `xvfb-run` dependency).
