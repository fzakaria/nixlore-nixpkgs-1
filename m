From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_7: provide hashes for all 7.x releases.
Date: Tue, 01 Apr 2025 20:55:36 +0000
Message-ID: <394966.rc2023665418@nixpkgs.nixlore.dev>
In-Reply-To: <394966.patch.1bd2125b7bdc@nixpkgs.nixlore.dev>
References: <394966@nixpkgs.nixlore.dev> <394966.patch.1bd2125b7bdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394966#discussion_r2023665418
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -52,7 +52,22 @@ let
> [...]
> +        # With the availability of a range of versions, maybe we can even use
> +        # that for a nix-backed `baselisk` functionality ?
> +        "7.3.1" = "sha256-8FAfkMn8dM1pM9vcWeF7jWJy1sCfi448QomFxYlxR8c=";
> +        "7.3.2" = "sha256-jCRJCmRFsA63agStuwFy9cUbHtuu7vkf9/PH6Gx5If8=";
> +        "7.4.0" = "sha256-GY1wu3O5O7K2MMJv6wjE+DLnUgwjkHdmcqhT1o9G9Cg=";
> +        "7.4.1" = "sha256-gzhmGLxIn02jYmbvJiDsZKUmxobPBwQTMsr/fJU6+vU=";
> +        "7.5.0" = "sha256-nT2bdM88u6BAGHTDofcO/GUxh400FGsi1P0gknbvr90=";
> +        "7.6.0" = "sha256-eQKNB38G8ziDuorzoj5Rne/DZQL22meVLrdK0z7B2FI=";

bazelDeps FOD hash also needs to be dispatched depending on the version. It may potentially be the same for some versions, or versions could even build with bazelDeps from other version but it'd be a sneaky diff in what's being built, so explicit FOD hash value per version is needed
