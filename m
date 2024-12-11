From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tdf: unstable-2024-10-09 -> 0.2.0
Date: Wed, 11 Dec 2024 00:26:59 +0000
Message-ID: <361832.rc1879133440@nixpkgs.nixlore.dev>
In-Reply-To: <361832.patch.fea4c740392a@nixpkgs.nixlore.dev>
References: <361832@nixpkgs.nixlore.dev> <361832.patch.fea4c740392a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361832#discussion_r1879133440
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdf/package.nix b/pkgs/by-name/td/tdf/package.nix
> @@ -8,25 +8,21 @@
> [...]
> -      "ratatui-0.28.1" = "sha256-riVdXpHW5J1f4YY2A32YLpwydxn/kJ1cHRdm7CCdoN8=";
> -      "ratatui-image-2.0.1" = "sha256-ZFd7ABeyuO270vWEZEE685Bil6sq3RndqoD7TSU8qmU=";
> -      "vb64-0.1.2" = "sha256-Ypb59Rtn0ZkP6fwqIqOEeiNLcmzB368CkViIVCxpCI8=";
> -    };
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit src;
> +    hash = "sha256-krIPfi4SM4uCw7NLauudwh1tgAaB8enDWnMC5X16n48=";
>    };

```suggestion
  useFetchCargoVendor = true;
  cargoHash = "sha256-krIPfi4SM4uCw7NLauudwh1tgAaB8enDWnMC5X16n48=";
```
