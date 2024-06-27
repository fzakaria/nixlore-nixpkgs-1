From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] python3Packages.torch: general cleanups and fixups
Date: Thu, 27 Jun 2024 20:08:24 +0000
Message-ID: <319711.rc1657755416@nixpkgs.nixlore.dev>
In-Reply-To: <319711.patch.c48a0d3f92d6@nixpkgs.nixlore.dev>
References: <319711@nixpkgs.nixlore.dev> <319711.patch.c48a0d3f92d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319711#discussion_r1657755416
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -80,24 +73,104 @@
> [...]
> +  cudaBuildInputs =
> +    let
> +      # NOTE: Reminder that due to the way cudaPackages are created, lib.getOutput and friends don't work.
> +      # As such, we need to create our own functions to get the dev and lib outputs.
> +      getDevAndLib = pkg: [
> +        pkg.dev
> +        pkg.lib
> +      ];

Usually `dev` propagates `lib`
