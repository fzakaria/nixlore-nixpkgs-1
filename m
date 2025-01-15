From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.keras: 3.7.0 -> 3.8.0
Date: Wed, 15 Jan 2025 10:06:58 +0000
Message-ID: <371938.rc1916282592@nixpkgs.nixlore.dev>
In-Reply-To: <371938.rc1916240541@nixpkgs.nixlore.dev>
References: <371938@nixpkgs.nixlore.dev> <371938.rc1916240541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371938#discussion_r1916282592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
> @@ -132,46 +133,51 @@ buildPythonPackage rec {
> [...]
> +      # AssertionError: assert 23 == 21
> +      "test_auto_num_threads"
> +
> +      # Flaky (hangs indefinitely on some CPUs)
> +      "test_gae_multidim"
> +      "test_gae_param_as_tensor"
> +    ]
> +    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [

I raised that issue months ago with that exact change pattern and was ignored.
