From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.insightface: disable tests on aarch64
Date: Mon, 28 Oct 2024 16:03:49 +0000
Message-ID: <351917.rc1819338738@nixpkgs.nixlore.dev>
In-Reply-To: <351917.patch.f3048326c03b@nixpkgs.nixlore.dev>
References: <351917@nixpkgs.nixlore.dev> <351917.patch.f3048326c03b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351917#discussion_r1819338738
X-GitHub-Login: alexandru0-dev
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
> +    ++ (if stdenv.system == "aarch64-linux" then [ ] else [ pytestCheckHook ]);

should be something like this instead:
```nix
++ lib.optionals (stdenv.system != "aarch64-linux") [ pytestCheckHook ];
