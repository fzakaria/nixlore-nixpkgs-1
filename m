From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycdio: drop nose dependency
Date: Sat, 10 Aug 2024 02:45:06 +0000
Message-ID: <330695.rc1712502270@nixpkgs.nixlore.dev>
In-Reply-To: <330695.rc1712496119@nixpkgs.nixlore.dev>
References: <330695@nixpkgs.nixlore.dev> <330695.rc1712496119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330695#discussion_r1712502270
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycdio/default.nix b/pkgs/development/python-modules/pycdio/default.nix
> @@ -29,23 +32,32 @@ buildPythonPackage rec {
> [...]
>    '';
>  
> +  pytestFlagsArray = [
> +    "test/test-cdio.py"
> +    "test/test-cdtext.py"
> +    "test/test-iso.py"
> +    "test/test-isocopy.py"
> +  ];

Probably, we can't. The upstream uses `-` instead of `_`.
https://docs.pytest.org/en/7.1.x/explanation/goodpractices.html#conventions-for-python-test-discovery
