From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] curl: fix build failures due to needing to propagate frameworks
Date: Thu, 26 Oct 2023 17:15:41 +0000
Message-ID: <263598.rc1373494321@nixpkgs.nixlore.dev>
In-Reply-To: <263598.patch.c2a623b52a1f@nixpkgs.nixlore.dev>
References: <263598@nixpkgs.nixlore.dev> <263598.patch.c2a623b52a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263598#discussion_r1373494321
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -246,4 +246,103 @@ rec {
> [...]
>      });
> +
> +  # Overriding the SDK changes the Darwin SDK used to build the package, which:
> +  # * Ensures that the compiler and bintools have the correct Libsystem version; and
> +  # * Replaces any SDK references with those in the SDK corresponding to requested SDK version.
> +  #
> +  # `sdkVersion` can be any of the following:
> +  # * A version string indicating the requested SDK version; or

If the "; and" from before is dropped the "; or" here needs the same treatment.
