From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.insightface: disable tests on aarch64
Date: Tue, 29 Oct 2024 09:23:36 +0000
Message-ID: <351917.rc1820419489@nixpkgs.nixlore.dev>
In-Reply-To: <351917.patch.f3048326c03b@nixpkgs.nixlore.dev>
References: <351917@nixpkgs.nixlore.dev> <351917.patch.f3048326c03b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351917#discussion_r1820419489
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
> @@ -56,12 +57,14 @@ python.pkgs.buildPythonApplication rec {
> [...]
> +  nativeCheckInputs =
> +    with python.pkgs;
> +    [
> +      httpx
> +      pytest-asyncio
> +      pytest-mock
> +    ]
> +    ++ lib.optionals (stdenv.buildPlatform.system != "aarch64-linux") [ pytestCheckHook ];

Could you disable checkPhase instead?
Also, please add a comment why we need to disable tests.

```nix
doCheck = stdenv.buildPlatform.system != "aarch64-linux";
```
