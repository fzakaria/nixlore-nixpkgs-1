From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 3.2.6 -> 4.0.2
Date: Thu, 22 May 2025 16:13:05 +0000
Message-ID: <409743.c2901820038@nixpkgs.nixlore.dev>
In-Reply-To: <409743@nixpkgs.nixlore.dev>
References: <409743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409743#issuecomment-2901820038
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should update some of the comments to point to the new tags. The lines have moved around a bit.

https://github.com/NixOS/nixpkgs/blob/2795c506fe8fb7b03c36ccb51f75b6df0ab2553f/pkgs/by-name/fl/fluent-bit/package.nix#L41-L60

```nix
  # The source build documentation covers some dependencies and CMake options.
  #
  # - Linux: https://docs.fluentbit.io/manual/installation/sources/build-and-install
  # - Darwin: https://docs.fluentbit.io/manual/installation/macos#compile-from-source
  #
  # Unfortunately, fluent-bit vends many dependencies (e.g. luajit) as source files and tries to compile them by
  # default, with none of their dependencies and CMake options documented.
  #
  # Fortunately, there's the undocumented `FLB_PREFER_SYSTEM_LIBS` CMake option to link against system libraries for
  # some dependencies.
  #
  # https://github.com/fluent/fluent-bit/blob/v4.0.2/CMakeLists.txt#L245-L255
  #
  # Like `FLB_PREFER_SYSTEM_LIBS`, several CMake options aren't documented.
  #
  # https://github.com/fluent/fluent-bit/blob/v4.0.2/CMakeLists.txt#L142-L191
  #
  # The CMake options may differ across target platforms. We'll stick to the minimum.
  #
  # https://github.com/fluent/fluent-bit/tree/v4.0.2/packaging/distros
```
