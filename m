From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [wip] triton-bin: fix build
Date: Sun, 27 Oct 2024 14:51:26 +0000
Message-ID: <351627.rc1818117311@nixpkgs.nixlore.dev>
In-Reply-To: <351627.rc1818067147@nixpkgs.nixlore.dev>
References: <351627@nixpkgs.nixlore.dev> <351627.rc1818067147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351627#discussion_r1818117311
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

Thanks, I've pushed a fix. This one bypasses the fallback logic, since otherwise I'd have to start testing if the directories exist before invoking the fallback, which is a larger patch. I guess we could do that if we really care about falling back to ldconfig.

Personally, when I use this type of thing on non-nixos, I just set up `/run/opengl-driver/lib` to point to my driver install.
