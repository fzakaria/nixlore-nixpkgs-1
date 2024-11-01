From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libogg: allow dependents to find it with cmake
Date: Fri, 01 Nov 2024 00:48:04 +0000
Message-ID: <338338.c2451085585@nixpkgs.nixlore.dev>
In-Reply-To: <338338@nixpkgs.nixlore.dev>
References: <338338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338338#issuecomment-2451085585
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @doronbehar, I believe this change removes the shared libraries from the output and breaks `citrix_workspace` as a result.

> ## Building with CMake ##
> 
> [...]
>
> Note that by default cmake generates projects that will build static libraries.
> To generate projects that will build dynamic library use `BUILD_SHARED_LIBS` option like this:
> 
>     cmake -G YOUR-PROJECT-GENERATOR -DBUILD_SHARED_LIBS=1 ..
> 
> After projects are generated use them as usual

https://gitlab.archlinux.org/archlinux/packaging/packages/libogg/-/blob/main/PKGBUILD?ref_type=heads#L30
