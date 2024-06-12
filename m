From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add objectstore test, refactor testing structure
Date: Wed, 12 Jun 2024 12:05:19 +0000
Message-ID: <319048.rc1636343020@nixpkgs.nixlore.dev>
In-Reply-To: <319048.rc1634768783@nixpkgs.nixlore.dev>
References: <319048@nixpkgs.nixlore.dev> <319048.rc1634768783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319048#discussion_r1636343020
X-GitHub-Login: globin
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

I am still watching, just don't have enough free time to actively work on larger issues and generally don't want to interfere with low quality feedback. If there were urgent matters to be worked on, I'd still do so.
