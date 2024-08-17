From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.openstep-parser: init at 2.0.1
Date: Sat, 17 Aug 2024 11:07:55 +0000
Message-ID: <335100.rc1720759232@nixpkgs.nixlore.dev>
In-Reply-To: <335100.patch.0cdca2f803ff@nixpkgs.nixlore.dev>
References: <335100@nixpkgs.nixlore.dev> <335100.patch.0cdca2f803ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335100#discussion_r1720759232
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openstep-parser/default.nix b/pkgs/development/python-modules/openstep-parser/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "kronenthaler";
> +    repo = "openstep-parser";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-xBxbSKiF6zVTwZGGjPADx1LkhQjX2VHZsct/xf3rkTs=";

```suggestion
    hash = "sha256-saRf8vm1triAaJ+iZENtreb/QFUa3OICHh/7ImXA2yo=";
```
The hash seems be incorrect.
```
error: hash mismatch in fixed-output derivation '/nix/store/l185z4wnq6jllw78ga0n12v51z74xdga-source.drv':
         specified: sha256-xBxbSKiF6zVTwZGGjPADx1LkhQjX2VHZsct/xf3rkTs=
            got:    sha256-saRf8vm1triAaJ+iZENtreb/QFUa3OICHh/7ImXA2yo=
```
