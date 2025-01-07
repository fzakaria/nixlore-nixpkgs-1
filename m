From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envoy: fix build, 1.32.0 -> 1.32.3
Date: Tue, 07 Jan 2025 14:00:05 +0000
Message-ID: <370258.rc1905497791@nixpkgs.nixlore.dev>
In-Reply-To: <370258.rc1900973884@nixpkgs.nixlore.dev>
References: <370258@nixpkgs.nixlore.dev> <370258.rc1900973884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370258#discussion_r1905497791
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
> @@ -31,30 +32,52 @@ let
> [...]
>    };
>  
>    # these need to be updated for any changes to fetchAttrs
>    depsHash =
>      {
> -      x86_64-linux = "sha256-LkDNPFT7UUCsGPG1dMnwzdIw0lzc5+3JYDoblF5oZVk=";
> +      x86_64-linux = "sha256-KQ0ZxLC/ZLLcypmb1UlVXvLWErLmxuednjKRFaBgKuQ=";
>        aarch64-linux = "sha256-DkibjmY1YND9Q2aQ41bhNdch0SKM5ghY2mjYSQfV30M=";

I think I have an idea:

The `crates_repository` repo rule is probably what adds the dependency on `@cargo_bazel_bootstrap//:cargo-bazel`:

https://github.com/bazelbuild/rules_rust/blob/1d0fe8a19c8bb50f20556e63b99d2e5290c2e4e9/crate_universe/private/crates_repository.bzl#L256-L261

In envoy, this is introduced here:

https://github.com/envoyproxy/envoy/blob/58bd599ebd5918d4d005de60954fcd2cb00abd95/bazel/dependency_imports.bzl#L204-L210

With a small patch, you could add a `generator` attr to this invocation of `crates_repository`. This must point to a local definition (in a `BUILD` file) of your own `cargo_bazel_bootstrap` (with a chosen timeout). It can look similar to the one [used by rules_rust](https://github.com/bazelbuild/rules_rust/blob/1d0fe8a19c8bb50f20556e63b99d2e5290c2e4e9/crate_universe/deps_bootstrap.bzl#L35-L36).
