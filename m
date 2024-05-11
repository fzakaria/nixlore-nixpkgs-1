From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.accelerate: fix/skip failing darwin tests
Date: Sat, 11 May 2024 14:07:42 +0000
Message-ID: <310829.rc1597454362@nixpkgs.nixlore.dev>
In-Reply-To: <310829.patch.654f69d29f0d@nixpkgs.nixlore.dev>
References: <310829@nixpkgs.nixlore.dev> <310829.patch.654f69d29f0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310829#discussion_r1597454362
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
> @@ -103,6 +107,10 @@ buildPythonPackage rec {
>      "accelerate"
>    ];
>  
> +  # Otherwise, TestBlocksMethods.test_set_share_in_colab fails with
> +  # OSError: Cannot find empty port in range: 7860-7959.

```suggestion
```
I don't think this comment is necessary because `__darwinAllowLocalNetworking` is used correctly.
