From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [wip] triton-bin: fix build
Date: Sun, 27 Oct 2024 11:35:18 +0000
Message-ID: <351627.rc1818068609@nixpkgs.nixlore.dev>
In-Reply-To: <351627.rc1818067147@nixpkgs.nixlore.dev>
References: <351627@nixpkgs.nixlore.dev> <351627.rc1818067147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351627#discussion_r1818068609
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/bin.nix b/pkgs/development/python-modules/triton/bin.nix
> @@ -51,29 +51,8 @@ buildPythonPackage rec {
> [...]
> -        # but basically upstream contains [cc, ..., "-lcuda", ...]
> -        # and we replace it with [..., "-lcuda", "-L/run/opengl-driver/lib", "-L$stubs", ...]
> -        old = [ "-lcuda" ];
> -        new = [
> -          "-lcuda"
> -          "-L${addDriverRunpath.driverLink}"
> -          "-L${cudaPackages.cuda_cudart}/lib/stubs/"
> -        ];

> how to repro

Remove the patch, try running a gpu test in a nixos environment, observe that triton tries running ldconfig which doesn't exist

> I doubt it's correct to remove it

Yes please if you're using triton-bin do rewrite the patch. The intent is that in a nixos environment triton should load libcuda from `${addDriverRunpath.driverLInk}/lib` and not try to run ldconfig. It's ok (maybe even desirable) to keep the fallback path for non-nixos environments like ubuntu
