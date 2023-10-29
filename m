From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] (dlang-dfmt): (init at version v0.15.0)
Date: Sun, 29 Oct 2023 16:53:43 +0000
Message-ID: <264148.rc1375472728@nixpkgs.nixlore.dev>
In-Reply-To: <264148.patch.44ba2bae25b2@nixpkgs.nixlore.dev>
References: <264148@nixpkgs.nixlore.dev> <264148.patch.44ba2bae25b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264148#discussion_r1375472728
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dlang-dfmt/mkDub.nix b/pkgs/development/tools/misc/dlang-dfmt/mkDub.nix
> @@ -0,0 +1,141 @@
> +{ pkgs ? import <nixpkgs> { }, stdenv ? pkgs.stdenv, lib ? pkgs.lib
> +, dtools ? pkgs.dtools or pkgs.rdmd, dmd ? pkgs.dmd, dcompiler ? dmd
> +, dub ? pkgs.dub }:
> +
> +with stdenv;

Filewide `with` statements like this can easily cause confusion, as it can expose quite a lot of symbols into the current namespace. It's not obvious looking at the functions below where they come from. Let's remove it, and rather use `stdenv.*` whenever you need to use something from it.
