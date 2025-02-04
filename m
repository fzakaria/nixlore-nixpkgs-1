From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: only use zerocallusedregs on gcc11+ x86, aarch64
Date: Tue, 04 Feb 2025 06:42:10 +0000
Message-ID: <377690.rc1940587331@nixpkgs.nixlore.dev>
In-Reply-To: <377690.patch.90c37d31cb12@nixpkgs.nixlore.dev>
References: <377690@nixpkgs.nixlore.dev> <377690.patch.90c37d31cb12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377690#discussion_r1940587331
X-GitHub-Login: tobim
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

According to https://gcc.gnu.org/bugzilla/show_bug.cgi?id=97680#c10 (the Author implemented the flag)
this should be
```suggestion
      optional (!(atLeast11 && (targetPlatform.isx86_64 || targetPlatform.isAarch64 || targetPlatform.isSparc))) "zerocallusedregs"
```
