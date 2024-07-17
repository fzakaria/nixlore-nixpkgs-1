From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311Packages: Add a few -numpy_2 packages
Date: Wed, 17 Jul 2024 01:09:38 +0000
Message-ID: <327437.rc1680228187@nixpkgs.nixlore.dev>
In-Reply-To: <327437.patch.bd5e710dcd63@nixpkgs.nixlore.dev>
References: <327437@nixpkgs.nixlore.dev> <327437.patch.bd5e710dcd63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327437#discussion_r1680228187
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -55,10 +55,12 @@ let
>        sha256 = hash;
>      }
>    ) datasetsHashes;
> +  isNumpy2 = (lib.versions.major numpy.version) == "2";
> +  numpyCoreDir = "${lib.optionalString isNumpy2 "_"}core";

When numpy 1 and 2 coexist, it is hard to do such a hack for every downstream package.
Could we add `dev` to outputs to integrate the differences?
