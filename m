From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rclip: init at 1.7.6
Date: Wed, 06 Dec 2023 06:44:29 +0000
Message-ID: <270808.rc1416746825@nixpkgs.nixlore.dev>
In-Reply-To: <270808.patch.d17443fb12c5@nixpkgs.nixlore.dev>
References: <270808@nixpkgs.nixlore.dev> <270808.patch.d17443fb12c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270808#discussion_r1416746825
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rclip/package.nix b/pkgs/by-name/rc/rclip/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "rclip" ];
> +
> +  pytestFlagsArray = [
> +    # requires network
> +    "--ignore=tests/e2e/test_rclip.py"
> +  ];

```suggestion
  disabledTestPaths = [
    # requires network
    "tests/e2e/test_rclip.py"
  ];
```
