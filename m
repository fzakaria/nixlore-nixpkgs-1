From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages.setupCudaHook: propagate deps and the hook
Date: Fri, 01 Dec 2023 17:24:02 +0000
Message-ID: <271078.rc1412387453@nixpkgs.nixlore.dev>
In-Reply-To: <271078@nixpkgs.nixlore.dev>
References: <271078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271078#discussion_r1412387453
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/overrides.nix b/pkgs/development/compilers/cudatoolkit/redist/overrides.nix
> @@ -52,34 +52,8 @@ in
> [...]
> -    # so that the final offsets for the propagated hook would be `(-1, 0) +
> -    # (0, 0) = (-1, 0)`.
> -    #
> -    # In practice, TargetTarget appears to work:
> -    # https://gist.github.com/fd80ff142cd25e64603618a3700e7f82
> -    depsTargetTargetPropagated = [
> +    # One'd expect this should be depsHostHostPropagated, but that doesn't work
> +    propagatedBuildInputs = [

Here's evidence that `propagatedHostTargetDeps` (propagatedBuildInputs) work and `HostHost` doesn't: https://gist.github.com/SomeoneSerge/7d0e633743175bee6470b03281fe74e1

Same goes for `BuildHost` instead of `BuildBuild` when propagating the hook to nvcc's users. Whatever the reason, a transitive dependency is assigned the offsets of `(prevHost + relHost, prevHost + relTarget)` rather than `(prevHost + relHost, prevTarget + relTarget)`: https://github.com/NixOS/nixpkgs/blob/82fa717f858db423d0275dfe028352424b29fce4/pkgs/stdenv/generic/setup.sh#L552-L560

The relevant message in the cross-compilation matrix: https://matrix.to/#/%23cross-compiling%3Anixos.org/%248lsLV15zqjt5JdopUy-3aD3o8ym1NdITs18bZRZXMc8?via=someonex.net&via=matrix.org&via=catgirl.cloud&via=nixos.dev (yet to receive replies)
