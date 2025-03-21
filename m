From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highs: 1.9.0 -> 1.10.0
Date: Fri, 21 Mar 2025 23:00:06 +0000
Message-ID: <391661.c2744638638@nixpkgs.nixlore.dev>
In-Reply-To: <391661@nixpkgs.nixlore.dev>
References: <391661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391661#issuecomment-2744638638
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, this update breaks `result/lib/cmake/highs/highs-targets.cmake`: there's now a non-existent path "/include".

Before:

```cmake
set_target_properties(highs::highs PROPERTIES
  COMPATIBLE_INTERFACE_STRING "HIGHS_MAJOR_VERSION"
  INTERFACE_HIGHS_MAJOR_VERSION "1"
  INTERFACE_INCLUDE_DIRECTORIES "${_IMPORT_PREFIX}/include;/nix/store/hvw39kz5pwlvfi286gwiqiwq9fpn4lxm-highs-1.9.0/include/highs"
  INTERFACE_LINK_LIBRARIES "Threads::Threads"
  INTERFACE_POSITION_INDEPENDENT_CODE "ON"
)
```

After:

```cmake
set_target_properties(highs::highs PROPERTIES
  COMPATIBLE_INTERFACE_STRING "HIGHS_MAJOR_VERSION"
  INTERFACE_HIGHS_MAJOR_VERSION "1"
  INTERFACE_INCLUDE_DIRECTORIES "/include;${_IMPORT_PREFIX}/include;/nix/store/r2z7ynp1qs8p1m8mqmqd7hvly6ml7j3c-highs-1.10.0/include/highs"
  INTERFACE_LINK_LIBRARIES "Threads::Threads"
  INTERFACE_POSITION_INDEPENDENT_CODE "ON"
)
```
