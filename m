From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaml-cpp: fix build with clang 16
Date: Fri, 03 Nov 2023 16:51:07 +0000
Message-ID: <265254.r1713149009@nixpkgs.nixlore.dev>
In-Reply-To: <265254@nixpkgs.nixlore.dev>
References: <265254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265254#pullrequestreview-1713149009
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with `yaml-cpp.override { stdenv = llvmPackages_16.stdenv; }` on x86_64-linux.

Before:
```
[ 64%] Building CXX object test/prefix/googlemock/CMakeFiles/gmock.dir/src/gmock-all.cc.o
In file included from /build/source/test/gtest-1.10.0/googlemock/src/gmock-all.cc:39:
In file included from /build/source/test/gtest-1.10.0/googlemock/include/gmock/gmock.h:59:
/build/source/test/gtest-1.10.0/googlemock/include/gmock/gmock-actions.h:455:3: error: definition of implicit copy constructor for 'PolymorphicAction<testing::internal::ReturnNullAction>' is deprecated because it has a user-declared copy assignment operator [-Werror,-Wdeprecated-copy]
```
After: Build is fixed.

LGTM.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
