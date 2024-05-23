From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] doc: autogenerate python interpreter table
Date: Thu, 23 May 2024 09:27:59 +0000
Message-ID: <313408.rc1611342932@nixpkgs.nixlore.dev>
In-Reply-To: <313408.rc1608538286@nixpkgs.nixlore.dev>
References: <313408@nixpkgs.nixlore.dev> <313408.rc1608538286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313408#discussion_r1611342932
X-GitHub-Login: SuperSandro2000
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

The namespacing is internal to lib, we shouldn't use it outside if there is no good reason.
