From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qmplay2: 24.04.07 -> 24.06.16
Date: Wed, 03 Jul 2024 16:02:21 +0000
Message-ID: <321056.rc1664433916@nixpkgs.nixlore.dev>
In-Reply-To: <321056.rc1663037641@nixpkgs.nixlore.dev>
References: <321056@nixpkgs.nixlore.dev> <321056.rc1663037641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321056#discussion_r1664433916
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qmplay2/sources.nix b/pkgs/by-name/qm/qmplay2/sources.nix
> @@ -0,0 +1,21 @@
> [...]
> +        rev = self.version;
> +        fetchSubmodules = true;
> +        hash = "sha256-ECDEyF16GwIKn1raG7J56HFMYk4G6ezwAG2BEy8hUZs=";
> +      };
> +    };
> +  in
> +    self;
> +}

> How does it help that the code is put into a seperate file if fetchSubmodules become discouraged or deprecated in the future?

As far as I rememeber, `fetchSubmodules` has some problems with reproducibility.
My intention is to push those submodules directly in a near future.

But this would generate a big block of code that is just a truckload of fetchers.
It clutters the already big package file.
So I detached the source acquisition to a separated file.

It indeed can help maintenance, since `package.nix` will deal with the build proper and `sources.nix` will deal with sources acquisition.

I have made a similar split before:

https://github.com/NixOS/nixpkgs/pull/310831
https://github.com/NixOS/nixpkgs/pull/319877
https://github.com/NixOS/nixpkgs/pull/322093

> And what is up with the weirdly recursive let block? 

I do not like `rec`. It caused too much problem before.
I prefer let-in, since it shows clearly the origin of each attribute.
