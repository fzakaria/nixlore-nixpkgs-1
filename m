From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxotron: fix build due to deprecated C stdint import in vendored dependency
Date: Sat, 20 Jan 2024 16:07:27 +0000
Message-ID: <281918.c1902163567@nixpkgs.nixlore.dev>
In-Reply-To: <281918@nixpkgs.nixlore.dev>
References: <281918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281918#issuecomment-1902163567
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[ 32%] Building CXX object externals/assimp/code/CMakeFiles/assimp.dir/AssetLib/LWO/LWOLoader.cpp.o
/tmp/nix-build-foxotron-2023-07-16.drv-0/source/externals/assimp/code/AssetLib/LWO/LWOLoader.cpp:289:31: error: variable 'p' set but not used [-Werror,-Wunused-but-set-variable]
            for (unsigned int p = 0, j = 0; j < mSurfaces->size(); ++j) {
                              ^
1 error generated.
```
I think chasing down a patch for every warning in this old assimp doesn't make sense…There's like 8 more afterwards. Let's just drop the second patch and instead do:
```nix
  postPatch = ''
    substituteInPlace CMakeLists.txt \
      --replace "set(CMAKE_OSX_ARCHITECTURES x86_64)" ""

    # Outdated vendored assimp, many warnings with newer compilers, too old for CMake option to control this
    substituteInPlace externals/assimp/code/CMakeLists.txt \
      --replace 'TARGET_COMPILE_OPTIONS(assimp PRIVATE -Werror)' ""
  '';
```
