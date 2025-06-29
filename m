From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/11]_darwin.libcxx:_(=E2=95=AF=C2=B0=E2=96=A1?= =?utf-8?q?=C2=B0=EF=BC=89=E2=95=AF=EF=B8=B5_=E2=94=BB=E2=94=81=E2=94=BB?=
Date: Sun, 29 Jun 2025 20:07:31 +0000
Message-ID: <398727.rc2173897851@nixpkgs.nixlore.dev>
In-Reply-To: <398727.patch.dc4c97529db7@nixpkgs.nixlore.dev>
References: <398727@nixpkgs.nixlore.dev> <398727.patch.dc4c97529db7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398727#discussion_r2173897851
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -9,6 +9,10 @@
>    and newer series. However, embedded chips without LSX (Loongson SIMD eXtension), such as 2K0300 SoC, are not
>    supported. `pkgsCross.loongarch64-linux-embedded` can be used to build software and systems for these platforms.
>  
> +- Darwin has switched to using the system libc++. This was done for improved compatibility and to avoid ODR violations.
> +  If a newer C++ library feature is not available on the default deployment target, you will need to increase the deployment target or use libc++ from LLVM.

Maybe shouldn’t recommend the LLVM `libc++` at present? And this is also probably zero impact for most users, so it might belong in the backward incompatibilities section instead.
