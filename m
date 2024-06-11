From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add objectstore test, refactor testing structure
Date: Tue, 11 Jun 2024 12:23:52 +0000
Message-ID: <319048.rc1634768783@nixpkgs.nixlore.dev>
In-Reply-To: <319048.patch.0b31ada92bde@nixpkgs.nixlore.dev>
References: <319048@nixpkgs.nixlore.dev> <319048.patch.0b31ada92bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319048#discussion_r1634768783
X-GitHub-Login: SuperSandro2000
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

We should probably drop the inactive maintainers
