From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib: fix #282184 and migrate to cuda redist packages
Date: Wed, 21 Feb 2024 19:25:21 +0000
Message-ID: <288857.rc1498177226@nixpkgs.nixlore.dev>
In-Reply-To: <288857.rc1496527825@nixpkgs.nixlore.dev>
References: <288857@nixpkgs.nixlore.dev> <288857.rc1496527825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288857#discussion_r1498177226
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -65,25 +71,51 @@ let
> [...]
> -  cudatoolkit_cc_joined = symlinkJoin {
> -    name = "${cudatoolkit.cc.name}-merged";
> +  backend_cc_joined = symlinkJoin {
> +    name = "cuda-cc-joined";
>      paths = [
> -      backendStdenv.cc
> +      effectiveStdenv.cc
>        binutils.bintools # for ar, dwp, nm, objcopy, objdump, strip

Ah, thanks for the pointer @SomeoneSerge ! I propose that we leave that to a future PR in the interest of keeping PRs as small as possible.
