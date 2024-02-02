From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parsedmarc: fix and switch to OpenSearch
Date: Fri, 02 Feb 2024 22:05:52 +0000
Message-ID: <285840.rc1476790910@nixpkgs.nixlore.dev>
In-Reply-To: <285840.patch.4e4d5bff6953@nixpkgs.nixlore.dev>
References: <285840@nixpkgs.nixlore.dev> <285840.patch.4e4d5bff6953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285840#discussion_r1476790910
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
> @@ -1,3 +1,24 @@
> +{ pythonPackages }:
> +let
> +  packages = pythonPackages.overrideScope (final: prev: {

We can't override within `pythonPackages`.
Should we set `meta.broken = true` if the elasticsearch or elasticsearch-dsl version is too high? I assume most of the Python API still works.
We can override the package in `all-packages.nix` or in the NixOS module.
