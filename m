From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Sat, 21 Dec 2024 11:30:27 +0000
Message-ID: <347194.rc1894606619@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1818179248@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1818179248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1894606619
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmsdials/default.nix b/pkgs/development/python-modules/cmsdials/default.nix
> @@ -11,6 +11,8 @@
>  }:
>  
>  buildPythonPackage rec {
> +  __structuredAttrs = true;
> +

If we need to have a demo package, then I think we should use one that would actually break with structuredAttrs. `python3Packges.six` only uses one item in `pythonImportsCheck` and one item in `pycheckFlagsArray` - those are the cases that normally don't break.

We'd need a package with multiple items in those lists, because those would break when turning on structuredAttrs before this PR.
