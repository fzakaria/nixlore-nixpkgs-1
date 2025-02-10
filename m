From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.flax: 0.10.1 -> 0.10.2
Date: Mon, 10 Feb 2025 22:28:01 +0000
Message-ID: <357410.c2649394983@nixpkgs.nixlore.dev>
In-Reply-To: <357410@nixpkgs.nixlore.dev>
References: <357410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357410#issuecomment-2649394983
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some progress in making the cmake build work
> 
> ```cmake
> # Findnanobind.cmake
> find_package(Python COMPONENTS Interpreter Development REQUIRED)
> find_package(nanobind CONFIG REQUIRED)
> nanobind_build_library(nanobind-static)
> ```
> 
> Edit: Well I don't think it can work this way now. Since nanobind expects you to build itself as part of the downstream project through its cmake api. But the meson cmake integration seems unable to actually do that.
> 
> Ref: [mesonbuild/meson#13101](https://github.com/mesonbuild/meson/issues/13101)

Thank you for having taken the time to look at this @NickCao.
As `flaxlib` is not doing anything currently, I guess that we can update the `flax` nonetheless.
