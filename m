From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] doc: autogenerate python interpreter table
Date: Thu, 23 May 2024 11:37:49 +0000
Message-ID: <313408.rc1611519705@nixpkgs.nixlore.dev>
In-Reply-To: <313408.rc1608538286@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev> <313408.rc1608538286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408#discussion_r1611519705
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/python-interpreter-table/collect-data/nix/toComparable.nix b/doc/doc-support/python-interpreter-table/collect-data/nix/toComparable.nix
> @@ -0,0 +1,32 @@
> [...]
> +- `toComparable "CPython 3.10"` returns `[ "CPython" 3 10 ]`
> +*/
> +{ lib }:
> +str:
> +let
> +  inherit (lib.lists) head length map tail;
> +  inherit (lib.strings) splitString toInt;
> +  inherit (lib.versions) splitVersion;

No the namespacing into sublibraries isn't internal (if it was, you couldn't access it from the outside!). Most functions are accessible from the top-level namespace though, so it's not a problem to mostly ignore the namespacing unless you need functions that aren't exposed from the top-level, or if you want to make the code a bit clearer.

This might change in the future with a `lib` namespace refactoring.
