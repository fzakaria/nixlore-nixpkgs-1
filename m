From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upstream wants to use static libs from CMake boost `No suitable build variant has been found`
Date: Thu, 31 Oct 2024 00:20:47 +0000
Message-ID: <352500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352500
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
-- Found Boost 1.81.0 at /nix/store/ma58hiwg6qjyg02nyq4gz619dr248bak-boost-1.81.0-dev/lib/cmake/Boost-1.81.0
--   Requested configuration: QUIET REQUIRED COMPONENTS locale
-- Found boost_headers 1.81.0 at /nix/store/ma58hiwg6qjyg02nyq4gz619dr248bak-boost-1.81.0-dev/lib/cmake/boost_headers-1.81.0
-- Found boost_locale 1.81.0 at /nix/store/ma58hiwg6qjyg02nyq4gz619dr248bak-boost-1.81.0-dev/lib/cmake/boost_locale-1.81.0
--   [ ] libboost_locale.so.1.81.0
CMake Error at /nix/store/ma58hiwg6qjyg02nyq4gz619dr248bak-boost-1.81.0-dev/lib/cmake/Boost-1.81.0/BoostConfig.cmake:141 (find_package):
  Found package configuration file:
    /nix/store/ma58hiwg6qjyg02nyq4gz619dr248bak-boost-1.81.0-dev/lib/cmake/boost_locale-1.81.0/boost_locale-config.cmake
  but it set boost_locale_FOUND to FALSE so package "boost_locale" is
  considered to be NOT FOUND.  Reason given by package:
  No suitable build variant has been found.
  The following variants have been tried and rejected:
  * libboost_locale.so.1.81.0 (shared, Boost_USE_STATIC_LIBS=ON)
Call Stack (most recent call first):
  /nix/store/ma58hiwg6qjyg02nyq4gz619dr248bak-boost-1.81.0-dev/lib/cmake/Boost-1.81.0/BoostConfig.cmake:262 (boost_find_component)
  /nix/store/yzi080r2c1zn2jzrhcfdv7dmr92yw07l-cmake-3.29.6/share/cmake-3.29/Modules/FindBoost.cmake:594 (find_package)
  CMakeLists.txt:58 (find_package)
```

Can be fixed by adding `"-DBoost_USE_STATIC_LIBS=OFF"` to `cmakeFlags` or `(boost.override { enableStatic = true; })`
I think the first option is probably preferred.

The issue is caused by upstreams specifying they want to use static libs https://github.com/loot/loot/blob/316b3bbdff8be0f00215dec37456f9e12192e989/CMakeLists.txt#L53

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352500
