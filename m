From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Sat, 18 Jan 2025 21:10:03 +0000
Message-ID: <373563.rc1921175450@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.16b5545f9f51@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.16b5545f9f51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1921175450
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-typing/default.nix b/pkgs/development/python-modules/eth-typing/default.nix
> @@ -1,40 +1,45 @@
> [...]
> +    pytestCheckHook
> +    pytest-xdist
> +  ];
> +
>    pythonImportsCheck = [ "eth_typing" ];
>  
> -  meta = with lib; {
> +  disabledTests = [ "test_install_local_wheel" ];

```suggestion
  disabledTests = [
    # side-effect: runs pip online check and is blocked by sandbox
    "test_install_local_wheel"
  ];
```
