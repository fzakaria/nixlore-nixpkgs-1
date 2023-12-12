From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dlib: Inherit stdenv and build flags from main derivation, fix tests
Date: Tue, 12 Dec 2023 03:23:16 +0000
Message-ID: <273665.rc1423359421@nixpkgs.nixlore.dev>
In-Reply-To: <273665.rc1423351432@nixpkgs.nixlore.dev>
References: <273665@nixpkgs.nixlore.dev> <273665.rc1423351432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273665#discussion_r1423359421
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dlib/default.nix b/pkgs/development/python-modules/dlib/default.nix
> @@ -20,17 +17,24 @@ buildPythonPackage {
> [...]
> 
> -  setupPyBuildFlags = [
> -    "--set USE_SSE4_INSTRUCTIONS=${if sse4Support then "yes" else "no"}"
> -    "--set USE_AVX_INSTRUCTIONS=${if avxSupport then "yes" else "no"}"
> -  ];
> +  doCheck = !(
> +    # The tests attempt to use CUDA on the build platform.
> +    dlib.cudaSupport

Probably, but as each build takes 10-15 minutes on my laptop I don't have the time to determine which fail
