From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ducc0: 0.36.0 -> 0.37.1
Date: Tue, 11 Mar 2025 12:29:59 +0000
Message-ID: <388941.c2714000260@nixpkgs.nixlore.dev>
In-Reply-To: <388941@nixpkgs.nixlore.dev>
References: <388941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388941#issuecomment-2714000260
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ducc0` fails to build on darwin:
```
*** Building project with Ninja...
[27/42] Building CXX object CMakeFiles/ducc0.dir/python/misc_pymod.cc.o.cc.o[KK.oK49s0fxw0n1-python3.12-nanobind-2.5.0/lib/python3.12/site-packages/nanobind/src/nb_type.cpp.o[K[Kp.o
FAILED: CMakeFiles/ducc0.dir/python/misc_pymod.cc.o
/nix/store/0jd4fjnnrfz0dfxbc5lgfyxjfay73i77-clang-wrapper-19.1.7/bin/clang++ -DDUCC0_USE_NANOBIND -DPKGNAME=ducc0 -DPKGVERSION=0.37.0 -Dducc0_EXPORTS -I/tmp/nix-build-python3.12-ducc0-0.37.0.drv-0/source/src -isystem /nix/store/wwqdmdr2f5wrjnsjs64bny8df47>
In file included from /tmp/nix-build-python3.12-ducc0-0.37.0.drv-0/source/python/misc_pymod.cc:32:
In file included from /tmp/nix-build-python3.12-ducc0-0.37.0.drv-0/source/src/ducc0/../../python/module_adders.h:4:
/tmp/nix-build-python3.12-ducc0-0.37.0.drv-0/source/src/ducc0/bindings/pybind_utils.h:226:28: fatal error: no matching constructor for initialization of 'py::ndarray<py::numpy, long double>'
  226 |   py::ndarray<py::numpy,T> res(tmp->data(), shape.size(), shape.data(), owner, tmp->stride().data());
      |                            ^   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
