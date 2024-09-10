From: "callumio" <callumio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable Rust config based on arch and kernel version
Date: Tue, 10 Sep 2024 14:09:07 +0000
Message-ID: <341017.rc1752059255@nixpkgs.nixlore.dev>
In-Reply-To: <341017.patch.0c16cb3d4658@nixpkgs.nixlore.dev>
References: <341017@nixpkgs.nixlore.dev> <341017.patch.0c16cb3d4658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341017#discussion_r1752059255
X-GitHub-Login: callumio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -490,9 +490,12 @@ let
> [...]
>      # Once Rust in the kernel has more users, we can reconsider enabling it by default.
> -    rust = lib.optionalAttrs ((features.rust or false) && lib.versionAtLeast version "6.7") {
> -      RUST = yes;
> -      GCC_PLUGINS = no;
> +    rust = lib.optionalAttrs ((features.rust or false)
> +      && ((lib.versionAtLeast version "6.7" && stdenv.isx86_64)
> +        || (lib.versionAtLeast version "6.9" && stdenv.isAarch64)
> +        || (lib.versionAtLeast version "6.10" && stdenv.isRiscV64))) {

```suggestion
      && ((stdenv.isx86_64 && lib.versionAtLeast version "6.7")
        || (stdenv.isAarch64 && lib.versionAtLeast version "6.9")
        || (stdenv.isRiscV64 && lib.versionAtLeast version "6.10"))) {
```
This feels a lot more readable, especially at first glance - "archX requires at least versionY".
