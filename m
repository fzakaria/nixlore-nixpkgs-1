From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Mon, 09 Sep 2024 06:46:37 +0000
Message-ID: <338264.rc1749656266@nixpkgs.nixlore.dev>
In-Reply-To: <338264.patch.097532a3ccd2@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev> <338264.patch.097532a3ccd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#discussion_r1749656266
X-GitHub-Login: msanft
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

Should these be in `passthru`, or what's the catch here?
