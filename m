From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_7: provide hashes for all 7.x releases.
Date: Mon, 31 Mar 2025 20:11:12 +0000
Message-ID: <394966.rc2021701614@nixpkgs.nixlore.dev>
In-Reply-To: <394966.rc2021642438@nixpkgs.nixlore.dev>
References: <394966@nixpkgs.nixlore.dev> <394966.rc2021642438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394966#discussion_r2021701614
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

Then more hashes needs to be customizable as vendored dependencies can depend on bazel version, and bootstrapping bazel version also can change over the course of major release.
Additionally, if those hashes are put into nixpkgs I'd think they should be built&tested during CI effectively keeping a wide range of versions at the same time rather than the most recent minor+patch version which isn't the most common pattern in nixpkgs and a dedicated repository might be a better fit (like https://github.com/cachix/nixpkgs-python). Bazel maintainers team may have opinions there?

Also see https://github.com/NixOS/nixpkgs/issues/339241
