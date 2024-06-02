From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pyrad: fix build failing
Date: Sun, 02 Jun 2024 21:33:50 +0000
Message-ID: <310187.rc1623656306@nixpkgs.nixlore.dev>
In-Reply-To: <310187.patch.982fe358cae9@nixpkgs.nixlore.dev>
References: <310187@nixpkgs.nixlore.dev> <310187.patch.982fe358cae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310187#discussion_r1623656306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrad/default.nix b/pkgs/development/python-modules/pyrad/default.nix
> @@ -1,60 +1,58 @@
> [...]
> +  poetry-core,
> +  netaddr,
> +  six,
> +  unittestCheckHook,
> +  fetchPypi,
>  }:
> +let
> +  netaddr_0_8_0 = netaddr.overridePythonAttrs (oldAttrs: rec {

We normally never do this because if any other package carries netaddr, we immeadatly have a conflict. If the cli or something from the package is important, it should be exposed outside of pythonPackages.
