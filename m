From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [wip] triton-bin: fix build
Date: Tue, 29 Oct 2024 19:28:09 +0000
Message-ID: <351627.rc1821419373@nixpkgs.nixlore.dev>
In-Reply-To: <351627.rc1818067147@nixpkgs.nixlore.dev>
References: <351627@nixpkgs.nixlore.dev> <351627.rc1818067147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351627#discussion_r1821419373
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

> I just set up /run/opengl-driver/lib to point to my driver install.

That is definitely preferable to relying on ldconfig - from the user's PoV. On nixpkgs side though, I don't think we should be "breaking" upstream behaviour.
