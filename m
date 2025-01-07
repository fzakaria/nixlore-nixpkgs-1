From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envoy: fix build, 1.32.0 -> 1.32.3
Date: Tue, 07 Jan 2025 09:19:22 +0000
Message-ID: <370258.rc1905144184@nixpkgs.nixlore.dev>
In-Reply-To: <370258.rc1900973884@nixpkgs.nixlore.dev>
References: <370258@nixpkgs.nixlore.dev> <370258.rc1900973884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370258#discussion_r1905144184
X-GitHub-Login: msanft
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

This is caused by slow compilation on `binfmt_misc`. 

To allow compilation here, the [`timeout` of the `cargo_bazel_bootstrap`](https://github.com/bazelbuild/rules_rust/blob/1d0fe8a19c8bb50f20556e63b99d2e5290c2e4e9/crate_universe/deps_bootstrap.bzl#L35-L36) (and their [`cargo build` invocation](https://github.com/bazelbuild/rules_rust/blob/1d0fe8a19c8bb50f20556e63b99d2e5290c2e4e9/cargo/private/cargo_bootstrap.bzl#L85-L90), subsequently) needs to be adjusted.

I"m not exactly sure how to pass the args to `cargo_bazel_boostrap` here though, as we don't invoke it directly but only through the `@cargo_bazel_bootstrap//:cargo-bazel` syntax.

@malt3, by any chance, do you know a way to pass an argument to the generator if the rule doesn't expose a dedicated argument for passing them?
