From: "conroy-cheers" <conroy-cheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: only use zerocallusedregs on gcc11+ x86, aarch64
Date: Tue, 04 Feb 2025 12:32:21 +0000
Message-ID: <377690.rc1941081346@nixpkgs.nixlore.dev>
In-Reply-To: <377690.rc1940587331@nixpkgs.nixlore.dev>
References: <377690@nixpkgs.nixlore.dev> <377690.rc1940587331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377690#discussion_r1941081346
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
> +      optional (!(atLeast11 && (targetPlatform.isx86 || targetPlatform.isAarch64))) "zerocallusedregs"

Thanks for finding that, I had a look earlier and wasn't able to find a proper source. I originally tried using `isx86_64` but was scared off by the number of rebuilds - with the confirmation it's for x86_64 let's do that.
