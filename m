From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Tue, 14 Jan 2025 11:41:53 +0000
Message-ID: <373563.rc1914681923@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.30acf4b8f0db@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.30acf4b8f0db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1914681923
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-bloom/default.nix b/pkgs/development/python-modules/eth-bloom/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    hypothesis
> +    pytestCheckHook
> +    pytest-xdist
> +  ] ++ eth-hash.optional-dependencies.pycryptodome;
> +
> +  pythonImportsCheck = [ "eth_bloom" ];
> +
> +  disabledTests = [ "test_install_local_wheel" ];

```suggestion
  disabledTests = [
    # <Reason for skipping>
    "test_install_local_wheel"
  ];
```
(although in this case the name of the test says a lot already)
