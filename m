From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add objectstore test, refactor testing structure
Date: Wed, 12 Jun 2024 11:19:15 +0000
Message-ID: <319048.rc1636286180@nixpkgs.nixlore.dev>
In-Reply-To: <319048.rc1634768783@nixpkgs.nixlore.dev>
References: <319048@nixpkgs.nixlore.dev> <319048.rc1634768783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319048#discussion_r1636286180
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/basic.nix b/nixos/tests/nextcloud/basic.nix
> @@ -1,27 +1,27 @@
> [...]
> -in {
> -  name = "nextcloud-basic";
> +with import ../../lib/testing-python.nix { inherit system pkgs; };
> +runTest ({ config, ... }: {
> +  inherit name;
>    meta = with pkgs.lib.maintainers; {
> -    maintainers = [ globin eqyiel ];
> +    maintainers = [ globin eqyiel ma27 ];

I don't really want to offboard people on my own, even if it's just for a single package. That includes inhibiting PRs to await feedback on this (with a reasonable timeout). While (temporarily) revoking commit access is fine, removing people from all packages seems a little more painful (if I'm gone for a year, I don't want to re-add myself everywhere!).

In other words, I don't think ad-hoc actions help much here, we'd need a defined process for that.

For now, a maintainer doesn't have too much power & responsibilities, though it may be desirable, so I don't see the benefit of this as of now.
