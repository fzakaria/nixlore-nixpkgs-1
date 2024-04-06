From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onnxruntime
Date: Sat, 06 Apr 2024 15:45:03 +0000
Message-ID: <301949.c2041122175@nixpkgs.nixlore.dev>
In-Reply-To: <301949@nixpkgs.nixlore.dev>
References: <301949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301949#issuecomment-2041122175
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

even with cores=2 systemd ended up killing the process because of ram consumption (on the 24GB machine but I have a 16Gb swap). 
Someone mentioned disabling tests. When using cuda, they are disabled so I tried to disable
`    "-Donnxruntime_BUILD_UNIT_TESTS=ON"` (
and I also tried to disable python because why not, let's simplify the build (and also there is `passthru.tests = lib.optionalAttrs pythonSupport {` though I think only hydra would build those). but then the build fails with:
```
- Could NOT find Git (missing: GIT_EXECUTABLE) 
CMake Warning at CMakeLists.txt:1559 (message):
  MPI and NCCL disabled on Win build.


-- Looking for clock_gettime in rt
-- Looking for clock_gettime in rt - found
-- Configuring done (10.9s)
CMake Error at onnxruntime_unittests.cmake:766 (target_link_libraries):
  Target "onnxruntime_providers_cuda_ut" links to:

    GTest::gtest

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

Call Stack (most recent call first):
  CMakeLists.txt:1693 (include)


CMake Error at onnxruntime_unittests.cmake:61 (target_link_libraries):
  Target "onnxruntime_test_all" links to:

    GTest::gtest

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

Call Stack (most recent call first):
  onnxruntime_unittests.cmake:820 (AddTest)
  CMakeLists.txt:1693 (include)


CMake Error at onnxruntime_unittests.cmake:57 (target_link_libraries):
  Target "onnxruntime_shared_lib_test" links to:

    GTest::gtest

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

Call Stack (most recent call first):
  onnxruntime_unittests.cmake:1258 (AddTest)
  CMakeLists.txt:1693 (include)
```
so I think we need something extra in nix when disabling python.

I am trying again by disabling enableParallelBuild on my desktop, else I will try with a limited number of CPU on the 128GB ram server. I am a bit dubious on the -j and --cores setup becaue even with `--cores=2`, btop showed all of my 8 cores being used on the desktop :s It started being limited to 2 but then maybe onnxruntime detects the number of cores but towards the end, all cpus were used.
