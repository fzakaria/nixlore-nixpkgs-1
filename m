From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_7: provide hashes for all 7.x releases.
Date: Mon, 31 Mar 2025 19:21:37 +0000
Message-ID: <394966.rc2021642438@nixpkgs.nixlore.dev>
In-Reply-To: <394966.patch.1bd2125b7bdc@nixpkgs.nixlore.dev>
References: <394966@nixpkgs.nixlore.dev> <394966.patch.1bd2125b7bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394966#discussion_r2021642438
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -52,7 +52,22 @@ let
> [...]
>    src = fetchurl {
>      url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
> -    hash = "sha256-eQKNB38G8ziDuorzoj5Rne/DZQL22meVLrdK0z7B2FI=";
> +    hash =
> +      {
> +        # Hashes of all non-release candidate public releases of bazel 7
> +        # as some projects like to pin/use a very particular version; this
> +        # makes them easily accessible with an option override.

if the intent is to build those versions, then there's more hashes to customize, `bazelBootstrap` and `bazelDeps` may depend on bazel sources. At the same time, wouldn't it be possible to override `bazel_7.src.{url, hash}` directly if it is only for end-user use and ntot within nixpkgs via `buildBazelPackage`.
