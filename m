From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bookstack: Updated to accommodate passwordless login for mysql & Module now creates themes directory; nixosTests.bookstack: Updated to also test passwordless login for mysql; bookstack: Changed to allow themes directory to be writable
Date: Sat, 12 Jul 2025 15:32:51 +0000
Message-ID: <422309.rc2202760165@nixpkgs.nixlore.dev>
In-Reply-To: <422309.rc2197464370@nixpkgs.nixlore.dev>
References: <422309@nixpkgs.nixlore.dev> <422309.rc2197464370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422309#discussion_r2202760165
X-GitHub-Login: savyajha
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

One tests with a password, one without. I'll just use the one without, which can be enabled using the options I've specified in the deprecation notice.
