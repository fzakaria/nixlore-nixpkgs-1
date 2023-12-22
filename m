From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages.backendStdenv.cc: gccForLibs
Date: Fri, 22 Dec 2023 02:57:00 +0000
Message-ID: <275947.rc1434669708@nixpkgs.nixlore.dev>
In-Reply-To: <275947.patch.8eda4c36a50d@nixpkgs.nixlore.dev>
References: <275947@nixpkgs.nixlore.dev> <275947.patch.8eda4c36a50d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275947#discussion_r1434669708
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -259,6 +259,25 @@ stdenv.mkDerivation {
> [...]
> +    # stdenv's, as may be required e.g. by CUDAToolkit's nvcc.
> +    cxxStdlib =
> +      let
> +        givenLibcxx = libcxx.isLLVM or false;
> +        givenGccForLibs = useGccForLibs && gccForLibs.langCC or false;
> +      in
> +      if (!givenLibcxx) && givenGccForLibs then
> +        { kind = "libstdc++"; lib = gccForLibs; }

Nit: should this be `gccForLibs.lib` to be of the same "kind" as `libcxx`? This can't be `gccForLibs_solib` because the latter is a string (e.g. can't `gccForLibs_solib.version`)
