From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems: raise minimum loongarch64 feature support
Date: Thu, 22 May 2025 11:49:06 +0000
Message-ID: <403201.rc2102365371@nixpkgs.nixlore.dev>
In-Reply-To: <403201.patch.54e53047bfc8@nixpkgs.nixlore.dev>
References: <403201@nixpkgs.nixlore.dev> <403201.patch.54e53047bfc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403201#discussion_r2102365371
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -170,9 +170,17 @@ rec {
> [...]
>    };
>  
> -  loongarch64-linux = {
> +  # https://github.com/loongson/la-softdev-convention/blob/master/la-softdev-convention.adoc#10-operating-system-package-build-requirements
> +  loongarch64-linux = lib.recursiveUpdate platforms.loongarch64-multiplatform {
>      config = "loongarch64-unknown-linux-gnu";
>    };
> +  loongarch64_nosimd-linux = lib.recursiveUpdate platforms.loongarch64-multiplatform {

Probably `loongarch64-linux-embedded` following https://github.com/loongson/la-softdev-convention/blob/master/la-softdev-convention.adoc#102-embedded-operating-system-requirements?
