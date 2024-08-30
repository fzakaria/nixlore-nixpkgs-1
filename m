From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Fri, 30 Aug 2024 11:38:55 +0000
Message-ID: <338264.rc1738473600@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#discussion_r1738473600
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_73/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_73/default.nix
> @@ -0,0 +1,697 @@
> [...]
> +  IOKit,
> +  # Allow to independently override the jdks used to build and run respectively
> +  buildJdk,
> +  runJdk,
> +  # Always assume all markers valid (this is needed because we remove markers; they are non-deterministic).
> +  # Also, don't clean up environment variables (so that NIX_ environment variables are passed to compilers).
> +  enableNixHacks ? false,
> +  version ? "7.3.0",

We might want to target [7.3.1](https://github.com/bazelbuild/bazel/releases/tag/7.3.1) immediately since it contains bug fixes and should not require too many changes.
