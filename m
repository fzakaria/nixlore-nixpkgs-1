From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] python3Packages.torch: general cleanups and fixups
Date: Fri, 14 Jun 2024 13:30:11 +0000
Message-ID: <319711.rc1639834568@nixpkgs.nixlore.dev>
In-Reply-To: <319711.patch.c48a0d3f92d6@nixpkgs.nixlore.dev>
References: <319711@nixpkgs.nixlore.dev> <319711.patch.c48a0d3f92d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319711#discussion_r1639834568
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -7,17 +7,9 @@
> [...]
>    autoAddDriverRunpath,
> -  effectiveMagma ?
> -    if cudaSupport then
> -      magma-cuda-static
> -    else if rocmSupport then
> -      magma-hip
> -    else
> -      magma,

Why move this to `python-packages.nix`? I thought we specifically moved this from `python-packages.nix` to the local expression

(not to necessarily discourage the change, but why)
