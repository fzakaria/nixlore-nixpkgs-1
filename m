From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch.tests: MPS tests for darwin
Date: Tue, 29 Oct 2024 20:44:32 +0000
Message-ID: <351782.rc1821508671@nixpkgs.nixlore.dev>
In-Reply-To: <351782.r2403043655@nixpkgs.nixlore.dev>
References: <351782@nixpkgs.nixlore.dev> <351782.r2403043655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351782#discussion_r1821508671
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/mk-torch-compile-check.nix b/pkgs/development/python-modules/torch/mk-torch-compile-check.nix
> @@ -1,38 +1,34 @@
> [...]
> -        torch.randn(10, 10${deviceStr})))
> -  ''
> +  print(
> +    opt_foo2(
> +      torch.randn(10, 10${deviceStr}),
> +      torch.randn(10, 10${deviceStr})))
> +'' + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +  # MPS is built by default on Darwin, so test it.

let's avoid putting comments in nix strings. they mess with the drv hash
