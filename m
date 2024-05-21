From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.walrus: fix python 3.12 build
Date: Tue, 21 May 2024 06:24:48 +0000
Message-ID: <312546.rc1607709344@nixpkgs.nixlore.dev>
In-Reply-To: <312546.patch.317e40837c11@nixpkgs.nixlore.dev>
References: <312546@nixpkgs.nixlore.dev> <312546.patch.317e40837c11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312546#discussion_r1607709344
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/walrus/default.nix b/pkgs/development/python-modules/walrus/default.nix
> @@ -21,6 +22,13 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    # distutils has been deprecated, this wraps its import inside a try-catch
> +    # and fallsback to a fallback import.
> +    # Should not be necessary in future versions.
> +    ./fix-distutils-import.patch
> +  ];

Why don't you use this commit instead?
https://github.com/coleifer/walrus/commit/79e20c89aa4015017ef8a3e0b5c27ca2731dc9b2
