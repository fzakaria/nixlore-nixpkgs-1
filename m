From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tinygrad: init at 0.8.0
Date: Tue, 20 Feb 2024 23:27:51 +0000
Message-ID: <287914.rc1496677480@nixpkgs.nixlore.dev>
In-Reply-To: <287914.patch.b7bcf94a708c@nixpkgs.nixlore.dev>
References: <287914@nixpkgs.nixlore.dev> <287914.patch.b7bcf94a708c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287914#discussion_r1496677480
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpuctypes/default.nix b/pkgs/development/python-modules/gpuctypes/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +  # Require GPU access to run (not available in the sandbox)
> +  pytestFlagsArray = lib.optionals (!testCudaRuntime) [
> +    "-k" "'not TestCUDADevice'"
> +  ] ++ lib.optionals (!testRocmRuntime) [
> +    "-k" "'not TestHIPDevice'"
> +  ] ++ lib.optionals (testCudaRuntime || testOpenclRuntime || testRocmRuntime) [
> +    "-v"
> +  ];

Now we can disable the tests conditionally on whether a GPU is available in the sandbox:
https://gist.github.com/GaetanLepage/5cbaefd048c13626eb2eacf567809e49

Based on: https://github.com/NixOS/nixpkgs/pull/256230
