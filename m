From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_7: provide hashes for all 7.x releases.
Date: Mon, 31 Mar 2025 19:23:08 +0000
Message-ID: <394966.rc2021644256@nixpkgs.nixlore.dev>
In-Reply-To: <394966.patch.1bd2125b7bdc@nixpkgs.nixlore.dev>
References: <394966@nixpkgs.nixlore.dev> <394966.patch.1bd2125b7bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394966#discussion_r2021644256
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -52,7 +52,22 @@ let
> [...]
> +    hash =
> +      {
> +        # Hashes of all non-release candidate public releases of bazel 7
> +        # as some projects like to pin/use a very particular version; this
> +        # makes them easily accessible with an option override.
> +        #
> +        # With the availability of a range of versions, maybe we can even use
> +        # that for a nix-backed `baselisk` functionality ?

bazelisk can already work via FHS (and upstream bazel binaries), at least for some repositories, improving documentation and providing helpers to build FHS would be a good improvement there.
