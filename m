From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cardimpose: init at 0.2.1
Date: Wed, 11 Dec 2024 00:33:08 +0000
Message-ID: <363750.rc1879137570@nixpkgs.nixlore.dev>
In-Reply-To: <363750.rc1877289401@nixpkgs.nixlore.dev>
References: <363750@nixpkgs.nixlore.dev> <363750.rc1877289401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363750#discussion_r1879137570
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cardimpose/default.nix b/pkgs/development/python-modules/cardimpose/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  fetchPypi,
> +  setuptools,
> +  pymupdf,
> +}:
> +buildPythonPackage rec {
> +  pname = "cardimpose";
> +  version = "0.2.1";
> +  pyproject = true;

I've always felt that chapter is a bit vague since "all other formats are deprecated" could be referring to them being deprecated by Python or Nixpkgs itself...but AFAIK there is nothing else in Nixpkgs mentioning `setuptoolsBuildHook`, etc are deprecated. It also goes on to specifically mention the use of hooks right after `setuptools` compat, which I've always taken as advice that it's an alternative 🤷 

> Note that the pyproject format falls back to using setuptools, so you can use pyproject = true even if the package only has a setup.py. When set to false, you can use the existing [hooks](https://nixos.org/manual/nixpkgs/stable/#setup-hooks) or provide your own logic to build the package.

Since this is sorta unclear (and a nitpick on my part honestly 😆), it's not going to be a blocker ofc. Just a suggestion ;)
