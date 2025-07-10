From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bookstack: Updated to accommodate passwordless login for mysql & Module now creates themes directory; nixosTests.bookstack: Updated to also test passwordless login for mysql; bookstack: Changed to allow themes directory to be writable
Date: Thu, 10 Jul 2025 11:32:08 +0000
Message-ID: <422309.rc2197464370@nixpkgs.nixlore.dev>
In-Reply-To: <422309.patch.5fba2ce2a978@nixpkgs.nixlore.dev>
References: <422309@nixpkgs.nixlore.dev> <422309.patch.5fba2ce2a978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422309#discussion_r2197464370
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bookstack.nix b/nixos/tests/bookstack.nix
> @@ -6,9 +6,45 @@ let
> [...]
>    name = "bookstack";
> -  meta.maintainers = [ pkgs.lib.maintainers.savyajha ];
> +  meta = {
> +    maintainers = [ pkgs.lib.maintainers.savyajha ];
> +    platforms = pkgs.lib.platforms.linux;
> +  };
> +
> +  nodes.bookstackMysql1 = {

What's the difference between the two VMs?
