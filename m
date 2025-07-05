From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf_29: fix build by pinning abseil to 202407
Date: Sat, 05 Jul 2025 13:12:05 +0000
Message-ID: <422705.c3038909707@nixpkgs.nixlore.dev>
In-Reply-To: <422705@nixpkgs.nixlore.dev>
References: <422705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422705#issuecomment-3038909707
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`google-cloud-cpp` still fails to build:
```
CMake Error at /nix/store/52ya5pm3gg76sr55i78rdk56ly7v11d7-protobuf-29.5/lib/cmake/protobuf/protobuf-targets.cmake:65 (set_target_properties):
  The link interface of target "protobuf::libprotobuf" contains:

    absl::if_constexpr

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

Call Stack (most recent call first):
  /nix/store/52ya5pm3gg76sr55i78rdk56ly7v11d7-protobuf-29.5/lib/cmake/protobuf/protobuf-config.cmake:16 (include)
  cmake/FindgRPC.cmake:72 (find_package)
  CMakeLists.txt:223 (find_package)
```
