From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [wip] triton-bin: fix build
Date: Sun, 27 Oct 2024 11:27:00 +0000
Message-ID: <351627.rc1818067147@nixpkgs.nixlore.dev>
In-Reply-To: <351627.patch.585685ed261f@nixpkgs.nixlore.dev>
References: <351627@nixpkgs.nixlore.dev> <351627.patch.585685ed261f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351627#discussion_r1818067147
X-GitHub-Login: graham33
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

I doubt it's correct to remove it (hence [wip]). I expect the fix is to add the directories here: https://github.com/triton-lang/triton/blob/main/third_party/nvidia/backend/driver.py#L20, but I'm not sure how to repro the original problem this code is trying to fix.
