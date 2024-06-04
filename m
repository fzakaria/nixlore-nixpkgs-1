From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tinygrad: 0.8.0 -> 0.9.0
Date: Tue, 04 Jun 2024 09:08:28 +0000
Message-ID: <316931.rc1625648774@nixpkgs.nixlore.dev>
In-Reply-To: <316931.rc1625306039@nixpkgs.nixlore.dev>
References: <316931@nixpkgs.nixlore.dev> <316931.rc1625306039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316931#discussion_r1625648774
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/default.nix b/pkgs/development/python-modules/tinygrad/default.nix
> @@ -96,11 +144,57 @@ buildPythonPackage rec {
> [...]
> +    lib.optionals (!testCudaRuntime) [
> +      "-k"
> +      "'not TestCUDADevice'"
> +    ]
> +    ++ lib.optionals (!testRocmRuntime) [
> +      "-k"
> +      "'not TestHIPDevice'"
> +    ]

In the end, those test do not exist at all.
