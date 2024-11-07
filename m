From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pulumi: fix build
Date: Thu, 07 Nov 2024 07:12:08 +0000
Message-ID: <354150.rc1832163866@nixpkgs.nixlore.dev>
In-Reply-To: <354150.patch.e75af26e67d7@nixpkgs.nixlore.dev>
References: <354150@nixpkgs.nixlore.dev> <354150.patch.e75af26e67d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354150#discussion_r1832163866
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulumi/default.nix b/pkgs/development/python-modules/pulumi/default.nix
> @@ -22,9 +22,9 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [
>      semver
> -    protobuf
> +    protobuf4

Please don't propagate such a versioned package, since it causes a PYTHONPATH conflict.
Can we use `pythonRelaxDeps` instead? 

> Only unversioned attributes (e.g. pydantic, but not pypdantic_1) can be included in dependencies, since due to PYTHONPATH limitations we can only ever support a single version for libraries without running into duplicate module name conflicts.

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
