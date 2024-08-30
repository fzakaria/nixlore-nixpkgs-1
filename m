From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Fri, 30 Aug 2024 14:52:52 +0000
Message-ID: <338264.rc1738849633@nixpkgs.nixlore.dev>
In-Reply-To: <338264.rc1738473600@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev> <338264.rc1738473600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#discussion_r1738849633
X-GitHub-Login: flurie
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

I think you are correct. I will get that started. Hopefully it's nothing more than updating some hashes. Bazel has been known to break compatibility under the hood in a "patch" release, but I think this one should be low risk.
