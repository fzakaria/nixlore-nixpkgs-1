From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux/common-config: Adjust some options unavailable on i686
Date: Mon, 17 Mar 2025 05:59:41 +0000
Message-ID: <384588.rc1997980347@nixpkgs.nixlore.dev>
In-Reply-To: <384588.rc1990407583@nixpkgs.nixlore.dev>
References: <384588@nixpkgs.nixlore.dev> <384588.rc1990407583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384588#discussion_r1997980347
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -43,14 +43,22 @@ let
> [...]
> +      || stdenv.hostPlatform.isAarch64
> +      || (stdenv.hostPlatform.isRiscV64 && !stdenv.cc.isGNU)
> +    )
> +  );
>  
>    # Currently only enabling Rust by default on kernel 6.12+,
>    # which actually has features that use Rust that we want.
>    defaultRust = lib.versionAtLeast version "6.12" && rustAvailable;

Nope, the current logic is `(forceRust || defaultRust) && kernelSupportsRust;` (and with `kernelSupportsRust` only starting from 6.12 now, that is now a hard requirement for enabling rust and not forceable).
