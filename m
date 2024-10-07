From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brian2: 2.7.0 -> 2.7.1
Date: Mon, 07 Oct 2024 14:02:37 +0000
Message-ID: <346322.rc1790289933@nixpkgs.nixlore.dev>
In-Reply-To: <346322.patch.0c8fd3fb97fc@nixpkgs.nixlore.dev>
References: <346322@nixpkgs.nixlore.dev> <346322.patch.0c8fd3fb97fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346322#discussion_r1790289933
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/brian2/default.nix b/pkgs/development/python-modules/brian2/default.nix
> @@ -15,22 +16,22 @@
> [...]
> -  build-system = [ setuptools ];
> +  build-system = [ setuptools-scm ];
>  
>    dependencies = [
>      cython
>      jinja2
> -    numpy
> +    numpy_2

Please don't propagate `numpy_2`.

> Only unversioned attributes (e.g. pydantic, but not pypdantic_1) can be included in dependencies, since due to PYTHONPATH limitations we can only ever support a single version for libraries without running into duplicate module name conflicts.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
