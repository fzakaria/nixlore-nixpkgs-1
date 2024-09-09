From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Mon, 09 Sep 2024 12:58:44 +0000
Message-ID: <338264.rc1750214246@nixpkgs.nixlore.dev>
In-Reply-To: <338264.rc1749656266@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev> <338264.rc1749656266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#discussion_r1750214246
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -574,11 +696,13 @@ stdenv.mkDerivation rec {
> [...]
> +    #   inherit Foundation bazel_self lockfile repoCache;
> +    # };
> +    # TODO tests have not been updated yet and will likely need a rewrite
> +    # tests = callPackage ./tests.nix { inherit Foundation bazel_deps bazel_self; };
>  
>      # For ease of debugging
> -    inherit distDir repoCache lockfile;
> +    inherit bazel_deps bazel_fhs;

Despite being totally different as a result of the vendoring change, these were also useful for debugging (though I wonder if these should be camelCase instead), so that's why I included them.
