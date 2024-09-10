From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openscad-unstable
Date: Tue, 10 Sep 2024 16:31:14 +0000
Message-ID: <341043.c2341435331@nixpkgs.nixlore.dev>
In-Reply-To: <341043@nixpkgs.nixlore.dev>
References: <341043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341043#issuecomment-2341435331
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seem to be some thrust cmake issues (this is what I got on my machine right now:)

```
CMake Error at /nix/store/hg8miphrnqwp8j8p2czl1dns3157cy5b-nvidia-cccl-2.2.0/lib/cmake/thrust/thrust-config-version.cmake:4 (file):
  file failed to open for reading (No such file or directory):

    /nix/store/hg8miphrnqwp8j8p2czl1dns3157cy5b-nvidia-cccl-2.2.0/lib/cmake/thrust/../../thrust/version.h
Call Stack (most recent call first):
  submodules/manifold/src/utilities/CMakeLists.txt:27 (find_package)


CMake Error at /nix/store/hg8miphrnqwp8j8p2czl1dns3157cy5b-nvidia-cccl-2.2.0/lib/cmake/thrust/thrust-config-version.cmake:11 (math):
  math cannot parse the expression: " / 100000": syntax error, unexpected
  exp_DIVIDE (2).
Call Stack (most recent call first):
  submodules/manifold/src/utilities/CMakeLists.txt:27 (find_package)


CMake Error at /nix/store/hg8miphrnqwp8j8p2czl1dns3157cy5b-nvidia-cccl-2.2.0/lib/cmake/thrust/thrust-config-version.cmake:12 (math):
  math cannot parse the expression: "( / 100) % 1000": syntax error,
  unexpected exp_DIVIDE (3).
Call Stack (most recent call first):
  submodules/manifold/src/utilities/CMakeLists.txt:27 (find_package)


CMake Error at /nix/store/hg8miphrnqwp8j8p2czl1dns3157cy5b-nvidia-cccl-2.2.0/lib/cmake/thrust/thrust-config-version.cmake:13 (math):
  math cannot parse the expression: " % 100": syntax error, unexpected
  exp_MOD (2).
Call Stack (most recent call first):
  submodules/manifold/src/utilities/CMakeLists.txt:27 (find_package)


CMake Error at /nix/store/hg8miphrnqwp8j8p2czl1dns3157cy5b-nvidia-cccl-2.2.0/lib/cmake/thrust/thrust-config.cmake:698 (find_package):
  find_package called with invalid argument "ERROR.ERROR.ERROR."
Call Stack (most recent call first):
  submodules/manifold/src/utilities/CMakeLists.txt:27 (find_package)


CMake Error at /nix/store/hg8miphrnqwp8j8p2czl1dns3157cy5b-nvidia-cccl-2.2.0/lib/cmake/thrust/thrust-config.cmake:708 (find_package):
  find_package called with invalid argument "ERROR.ERROR.ERROR."
Call Stack (most recent call first):
  submodules/manifold/src/utilities/CMakeLists.txt:27 (find_package)
```

Will have to look later today. (Luckily, we soon won't need that for much longer once https://github.com/openscad/openscad/pull/5282 is in and we can update openscad with that)
