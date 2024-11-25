From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Mon, 25 Nov 2024 18:41:09 +0000
Message-ID: <357053.rc1857174588@nixpkgs.nixlore.dev>
In-Reply-To: <357053.patch.b88f5151351e@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev> <357053.patch.b88f5151351e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#discussion_r1857174588
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -983,7 +982,6 @@ rec {
>                '
>              '' else ''
>                fakeroot bash -c '
> -                source $stdenv/setup

This one and the one further up are odd / need double-checking. Stuff is passed to bash with single quotes, so `$stdenv` is not expanded from outer scope.

Is stdenv set as an environment variable here, so that the sourcing will actually work? Or is this another case of throwing an error silently because bash is called without `-e`?

In any case the script inside seems to reference `$out`.. so I guess instead of removing this line, I'd need to add the sourcing of the attrs file instead to make it work with structured attrs.
