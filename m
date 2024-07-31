From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.cron-descriptor: update, add pypaHooks, drop "setup.py test"
Date: Wed, 31 Jul 2024 11:51:15 +0000
Message-ID: <331241.rc1698378717@nixpkgs.nixlore.dev>
In-Reply-To: <331241.rc1698260891@nixpkgs.nixlore.dev>
References: <331241@nixpkgs.nixlore.dev> <331241.rc1698260891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331241#discussion_r1698378717
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cron-descriptor/default.nix b/pkgs/development/python-modules/cron-descriptor/default.nix
> @@ -1,32 +1,34 @@
> [...]
>  }:
>  
>  buildPythonPackage rec {
>    pname = "cron_descriptor";
> -  version = "1.4";
> +  version = "1.4.3";
> +  pyproject = true;
> +  build-system = [ setuptools ];

Is there a canonical ordering of those attributes defined somewhere?

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-function-buildpythonpackage-function seems to match what you described here, but isn't exhaustive. It can't be the argument order in mk-python-derivation.nix, I believe?

It be nice to avoid too much back and and forth on style-issues which don't make a semantic difference; especially for smaller changes like this. So while I am just adding nixpgks-rfc-style to a hook for my nixpkgs, is there either a list or even a linting option for this kind of issues?
