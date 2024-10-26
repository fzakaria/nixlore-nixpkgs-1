From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Sat, 26 Oct 2024 19:20:43 +0000
Message-ID: <338264.rc1817912014@nixpkgs.nixlore.dev>
In-Reply-To: <338264.patch.097532a3ccd2@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev> <338264.patch.097532a3ccd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#discussion_r1817912014
X-GitHub-Login: boltzmannrain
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

```suggestion
  # the future, as this is approximately 0.9GB.
```
For me it amounts to 840-870MB :thinking:
