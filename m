From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rclip: init at 1.7.6
Date: Wed, 06 Dec 2023 06:43:20 +0000
Message-ID: <270808.rc1416745965@nixpkgs.nixlore.dev>
In-Reply-To: <270808.patch.6a23eb87d0c2@nixpkgs.nixlore.dev>
References: <270808@nixpkgs.nixlore.dev> <270808.patch.6a23eb87d0c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270808#discussion_r1416745965
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/open-clip-torch/default.nix b/pkgs/development/python-modules/open-clip-torch/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    webdataset
> +  ];
> +
> +  pythonImportsCheck = [ "open_clip" ];
> +
> +  pytestFlagsArray = lib.optionals (stdenv.isAarch64 || stdenv.isDarwin) [
> +    "--ignore=tests/test_wds.py"
> +  ];

```suggestion
  disabledTestPaths = lib.optionals (stdenv.isAarch64 || stdenv.isDarwin) [
    "tests/test_wds.py"
  ];
```
