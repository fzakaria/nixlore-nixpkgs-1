From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Wed, 04 Sep 2024 20:24:22 +0000
Message-ID: <338264.rc1744369612@nixpkgs.nixlore.dev>
In-Reply-To: <338264.rc1739364026@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev> <338264.rc1739364026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#discussion_r1744369612
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -117,8 +100,126 @@ let
>        unzip
>        which
>        zip
> +      runJdk
> +      makeWrapper
>      ];
>  
> +  # Bootstrap an existing Bazel so we can vendor deps with vendor mode

Bazel does require itself to bootstrap as part of its own build, but we now need a version of Bazel 7.3 that we can use prior to building Bazel 7.3 in order to be able to run bazel vendor for the FOD that fetches the deps.

We should be able to bootstrap all combinations of darwin/linux and x86_64/arm64. We can certainly do that for linux, though I don't have an arm64-linux machine readily available. My understanding with the darwin derivation is that it builds but is essentially unusable, but I don't have the experience to confirm this. I'd be okay with delisting darwin support as long as people with this experience can verify that understanding.
