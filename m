From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Tue, 10 Sep 2024 22:11:51 +0000
Message-ID: <338264.rc1752809506@nixpkgs.nixlore.dev>
In-Reply-To: <338264.rc1749362262@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev> <338264.rc1749362262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#discussion_r1752809506
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -117,7 +100,137 @@ let
> [...]
> +  # See https://bazel.build/versions/7.3.0/external/vendor for details.
> +  # Note that it may be possible to vendor less than the full set of deps in
> +  # the future, as this is approximately 16GB.
> +  bazel_deps = stdenv.mkDerivation {
> +    name = "bazel_deps";
> +    src = fetchurl {
> +      url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
> +      hash = "sha256-8FAfkMn8dM1pM9vcWeF7jWJy1sCfi448QomFxYlxR8c=";

https://github.com/NixOS/nixpkgs/commit/a0ef387db3403a26b1018db2b8f8c97688ab8a5f
