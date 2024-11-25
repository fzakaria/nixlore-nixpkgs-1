From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Mon, 25 Nov 2024 19:18:32 +0000
Message-ID: <357053.rc1857223783@nixpkgs.nixlore.dev>
In-Reply-To: <357053.rc1857174588@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev> <357053.rc1857174588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#discussion_r1857223783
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

So, sourcing stdenv can make a difference here - for `fakeRootCommands`, which are `eval`-ed soon after.

One obvious thing that should be fixed: we need `-e` here. Once we have that, this script will fail building with structuredAttrs turned on, because `$stdenv` is not defined. So sourcing attrs should fix that.
