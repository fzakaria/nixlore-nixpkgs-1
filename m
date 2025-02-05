From: "conroy-cheers" <conroy-cheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: only use zerocallusedregs on gcc11+ x86, aarch64
Date: Wed, 05 Feb 2025 10:19:27 +0000
Message-ID: <377690.rc1942603793@nixpkgs.nixlore.dev>
In-Reply-To: <377690.rc1941093440@nixpkgs.nixlore.dev>
References: <377690@nixpkgs.nixlore.dev> <377690.rc1941093440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377690#discussion_r1942603793
X-GitHub-Login: conroy-cheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -321,7 +321,7 @@ pipe ((callFile ./common/builder.nix {}) ({
>      inherit langC langCC langObjC langObjCpp langAda langFortran langGo langD version;
>      isGNU = true;
>      hardeningUnsupportedFlags =
> -      optional (!atLeast11) "zerocallusedregs"
> +      optional (!(atLeast11 && (targetPlatform.isx86_64 || targetPlatform.isAarch64 || targetPlatform.isSparc))) "zerocallusedregs"

Sure, let's do that.
