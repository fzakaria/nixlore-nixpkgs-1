From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch.tests: MPS tests for darwin
Date: Wed, 30 Oct 2024 05:28:02 +0000
Message-ID: <351782.rc1821901228@nixpkgs.nixlore.dev>
In-Reply-To: <351782.rc1821509218@nixpkgs.nixlore.dev>
References: <351782@nixpkgs.nixlore.dev> <351782.rc1821509218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351782#discussion_r1821901228
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/mk-torch-compile-check.nix b/pkgs/development/python-modules/torch/mk-torch-compile-check.nix
> @@ -1,38 +1,34 @@
> [...]
> -        torch.randn(10, 10${deviceStr}),
> -        torch.randn(10, 10${deviceStr})))
> -  ''
> +  print(
> +    opt_foo2(
> +      torch.randn(10, 10${deviceStr}),
> +      torch.randn(10, 10${deviceStr})))
> +'' + lib.optionalString stdenv.hostPlatform.isDarwin ''

right, i believe all aarch64-darwin CPUs have a Metal-compatible GPU, but i'm not sure that all x86_64-darwin CPUs do
