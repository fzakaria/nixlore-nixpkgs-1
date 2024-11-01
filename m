From: "alexflurieagility" <alexflurieagility@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Fri, 01 Nov 2024 03:39:19 +0000
Message-ID: <338264.rc1825393780@nixpkgs.nixlore.dev>
In-Reply-To: <338264.rc1817912014@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev> <338264.rc1817912014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#discussion_r1825393780
X-GitHub-Login: alexflurieagility
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -117,8 +101,161 @@ let
> [...]
> +    targetPkgs = _: [ bazelBootstrap ];
> +    runScript = "bazel";
> +  };
> +
> +  # A FOD that vendors the Bazel dependencies using Bazel's new vendor mode.
> +  # See https://bazel.build/versions/7.3.0/external/vendor for details.
> +  # Note that it may be possible to vendor less than the full set of deps in
> +  # the future, as this is approximately 16GB.

At the time that was written, it was vendoring the entire build rather than just the required targets.
