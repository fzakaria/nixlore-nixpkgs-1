From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_testing: enable Rust by default if available
Date: Wed, 02 Oct 2024 17:35:11 +0000
Message-ID: <345980.rc1784951605@nixpkgs.nixlore.dev>
In-Reply-To: <345980.patch.067f0b55eeb4@nixpkgs.nixlore.dev>
References: <345980@nixpkgs.nixlore.dev> <345980.patch.067f0b55eeb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345980#discussion_r1784951605
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -33,10 +33,8 @@ let
> [...]
>  
>    # Currently only enabling Rust by default on kernel 6.12+,
> -  # which actually has features that use Rust that we want,
> -  # and only on x86_64, because of a nixpkgs rustc issue:
> -  # https://github.com/NixOS/nixpkgs/pull/315121#issuecomment-2135805876
> -  defaultRust = lib.versionAtLeast version "6.12" && stdenv.hostPlatform.isx86_64;
> +  # which actually has features that use Rust that we want.
> +  defaultRust = lib.versionAtLeast version "6.12";

```suggestion
  defaultRust = lib.versionAtLeast version "6.12" && (stdenv.hostPlatform.isx86_64 || stdenv.hostPlatform.isAarch64);
```
