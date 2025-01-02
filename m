From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] envoy: fix build, 1.32.0 -> 1.32.3
Date: Thu, 02 Jan 2025 15:11:17 +0000
Message-ID: <370258.rc1900973884@nixpkgs.nixlore.dev>
In-Reply-To: <370258.patch.2cecb7931519@nixpkgs.nixlore.dev>
References: <370258@nixpkgs.nixlore.dev> <370258.patch.2cecb7931519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370258#discussion_r1900973884
X-GitHub-Login: katexochen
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

deps build for aarch64 is broken on main, too.

```
ERROR: An error occurred during the fetch of repository 'cargo_bazel_bootstrap':
   Traceback (most recent call last):
        File "/build/output/external/rules_rust/cargo/private/cargo_bootstrap.bzl", line 218, column 35, in _cargo_bootstrap_repository_impl
                built_binary = cargo_bootstrap(
        File "/build/output/external/rules_rust/cargo/private/cargo_bootstrap.bzl", line 93, column 13, in cargo_bootstrap
                fail(_FAIL_MESSAGE.format(
Error in fail: Process exited with code '256'
# ARGV ########################################################################
[/build/source-patched/bazel/nix/cargo, "build", "--bin", "cargo-bazel", "--locked", "--target-dir", /build/output/external/cargo_bazel_bootstrap, "--manifest-path", /build/output/external/rules_rust/crate_universe/Cargo.toml, "--release"]

# STDOUT ######################################################################


# STDERR ######################################################################
Timed out
```
