From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qcad: 3.29.3.1 -> 3.29.4.1
Date: Thu, 15 Feb 2024 22:52:50 +0000
Message-ID: <288399.c1947469050@nixpkgs.nixlore.dev>
In-Reply-To: <288399@nixpkgs.nixlore.dev>
References: <288399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288399#issuecomment-1947469050
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin is failing because clang is using C++17 by default, but qcad is trying to use `std::binary_function`, which was removed in C++17. The language mode needs to be set to C++14.
```
In file included from src/rtree/BulkLoader.cc:36:
In file included from include/spatialindex/SpatialIndex.h:251:
include/spatialindex/MovingRegion.h:155:34: error: no template named 'binary_function' in namespace 'std'; did you mean '__binary_function'?
                        struct ascending: public std::binary_function<CrossPoint&, CrossPoint&, bool>
                                                 ~~~~~^~~~~~~~~~~~~~~
                                                      __binary_function
/nix/store/ymw82wxygwr9mia2qnh6a7pbw6jr2rjw-libcxx-16.0.6-dev/include/c++/v1/__functional/binary_function.h:49:1: note: '__binary_function' declared here
using __binary_function = __binary_function_keep_layout_base<_Arg1, _Arg2, _Result>;
^
```
