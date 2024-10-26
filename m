From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Sat, 26 Oct 2024 19:22:35 +0000
Message-ID: <338264.rc1817913283@nixpkgs.nixlore.dev>
In-Reply-To: <338264.patch.097532a3ccd2@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev> <338264.patch.097532a3ccd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#discussion_r1817913283
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
> @@ -117,8 +101,161 @@ let
> [...]
> +
> +  # A FOD that vendors the Bazel dependencies using Bazel's new vendor mode.
> +  # See https://bazel.build/versions/7.3.0/external/vendor for details.
> +  # Note that it may be possible to vendor less than the full set of deps in
> +  # the future, as this is approximately 16GB.
> +  bazelDeps =
> +    let
> +      bazelForDeps = if stdenv.hostPlatform.isDarwin then bazelBootstrap else bazelFhs;

```suggestion
      bazelForDeps = bazelBootstrap;
```
with `--batch` it seems that `bazelBootstrap` works fine, not sure how exactly was daemon mode failing without the wrapper.

But also wrapper doesn't add any extra dependencies and looks like a no-op, at the very least it'd be nice to add a comment on why add FHS wrapper, and why not on MacOS.
