From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.torch: unroll recursive git retrieval
Date: Mon, 04 Nov 2024 07:51:27 +0000
Message-ID: <277789.rc1827309227@nixpkgs.nixlore.dev>
In-Reply-To: <277789.patch.c243f041aa2b@nixpkgs.nixlore.dev>
References: <277789@nixpkgs.nixlore.dev> <277789.patch.c243f041aa2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277789#discussion_r1827309227
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -219,6 +223,27 @@ let
>      "Rocm support is currently broken because `rocmPackages.hipblaslt` is unpackaged. (2024-06-09)" =
>        rocmSupport;
>    };
> +
> +  git-unroll = fetchFromGitea {

This could be its own package, since it is also useful elsewhere. Can be done in another PR eventually
