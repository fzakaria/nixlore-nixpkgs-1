From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antifennel: init at 0.3.1
Date: Thu, 12 Jun 2025 04:23:19 +0000
Message-ID: <411023.rc2141686196@nixpkgs.nixlore.dev>
In-Reply-To: <411023.patch.509a0e8a81ce@nixpkgs.nixlore.dev>
References: <411023@nixpkgs.nixlore.dev> <411023.patch.509a0e8a81ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411023#discussion_r2141686196
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antifennel/package.nix b/pkgs/by-name/an/antifennel/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  lib,
> +  stdenv,
> +  luajit,
> +  luapkgs ? luajit.pkgs,
> +  pandoc,
> +  fennel-ls,
> +  fetchFromSourcehut,
> +  ...

1s to test it without the `...` I thought callPackage didn't like that? Suppose I will find out.

Edit: ok, so with the `...` it builds very quickly, even when I make sure it builds it from scratch by changing the drv

Without the `...` its... well I have no idea how long it takes but its still building after about 5 minutes...

I think the `...` should stay.

Edit: its STILL trying to build it without the `...`... I think those are some load-bearing `...`

Let me try to restart this build or something? Maybe it just flaked out? Im using `nix build .#antifennel` from within the nixpkgs repo directory
