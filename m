From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cx-freeze: revert disable check from #340104
Date: Sat, 19 Oct 2024 02:22:36 +0000
Message-ID: <349213.rc1807156441@nixpkgs.nixlore.dev>
In-Reply-To: <349213.patch.d35473d67c23@nixpkgs.nixlore.dev>
References: <349213@nixpkgs.nixlore.dev> <349213.patch.d35473d67c23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349213#discussion_r1807156441
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cx-freeze/default.nix b/pkgs/development/python-modules/cx-freeze/default.nix
> @@ -38,14 +39,17 @@ buildPythonPackage rec {
> [...]
>    dependencies = [
>      distutils
>      filelock
>      packaging
>      setuptools
>      wheel
> +    typing-extensions
>    ];

```suggestion
  ] ++ lib.optionals (pythonOlder "3.10") [
    typing-extensions
  ];
```
