From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] python3Packages.torch: general cleanups and fixups
Date: Fri, 14 Jun 2024 21:31:33 +0000
Message-ID: <319711.rc1640372839@nixpkgs.nixlore.dev>
In-Reply-To: <319711.rc1639834568@nixpkgs.nixlore.dev>
References: <319711@nixpkgs.nixlore.dev> <319711.rc1639834568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319711#discussion_r1640372839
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

- Eval errors are prevented by supplying default values
- The point of using `effective*` names is that we know for sure these don't exist in the package sets, so they're either explicitly supplied by the user or computed by us in the default value expression. (This is in response e.g. to "callPackages not to provide a value for some value")
- IIRC the call-site override approach can break with overlays (maybe this is what you refer to with the torch's magma selection logic)

But yes, it's annoying that `callPackage` actually serves multiple different purposes here, and also that it doesn't allow distinguishing between parent scopes at different depths... (to concur with "I'm also hesitant to use versioned package names; torch can build with CUDA 11.8 or 12.1")
