From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_megacmd_1.7.0_=E2=86=92_2.0.0?=
Date: Sat, 08 Feb 2025 02:11:57 +0000
Message-ID: <380258.c2644432093@nixpkgs.nixlore.dev>
In-Reply-To: <380258@nixpkgs.nixlore.dev>
References: <380258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380258#issuecomment-2644432093
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MEGAcmd's build system has changed significantly in 2.0.0 making packaging it much more challenging. We can no longer use the provided Makefile: upstream now uses cmake to build and vcpkg for package management. Its build process also tries to do many impure things :(

Here's my progress muddling so far while not being very familar with cmake or vcpkg:

First the build system [will try to clone vcpkg from source](https://github.com/meganz/MEGAcmd/blob/master/build/clone_vcpkg_from_baseline.sh). This can be prevented by setting `VCPKG_ROOT`. We can provide our own vcpkg source tree with
```
cp -Lr ${vcpkg.src} $VCPKG_ROOT
chmod +w -R $VCPKG_ROOT
```

It looks like [`trenchbroom`](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/applications/misc/trenchbroom/default.nix) is the most similarly-packaged derivation in NixOS, so I have tried to copy its approach, but not to much success. The build system will bootstrap vcpkg in [https://github.com/microsoft/vcpkg/blob/master/scripts/buildsystems/vcpkg.cmake](vcpkg.cmake) and fail due to missing `zip` and `unzip` dependencies. Once these are provided, the bootstrapping will fail due to trying to download `vcpkg-glibc` from github
```
Downloading vcpkg-glibc...
curl: (6) Could not resolve host: github.com
curl: (6) Could not resolve host: github.com
curl: (6) Could not resolve host: github.com
curl: (6) Could not resolve host: github.com
```

I have got a little further by replacing vcpkg.cmake with an empty file, skipping the bootstrapping process. At this point cmake's `find_package` fails to find most (all?) dependencies, complaining about missing configuration files and `Findxxx` modules. In the former case I have found config files for [`crytocpp`](https://github.com/abdes/cryptopp-cmake/blob/master/cryptopp/cryptoppConfig.cmake), [`libsodium`](https://github.com/microsoft/vcpkg/blob/master/ports/libsodium/sodiumConfig.cmake.in), and [`sqlite3`](https://github.com/microsoft/vcpkg/blob/master/ports/sqlite3/sqlite3-config.in.cmake) which seem to work, [this one for zenlib does not](https://github.com/MediaArea/ZenLib/blob/master/Project/CMake/ZenLibConfig.cmake.in) (syntax error). I am not sure why I need to provide these files or how the build would find libraries usually: probably consequence of trying to get around vcpkg? I have also not been able to provide any `Findxxx` modules, even after setting `CMAKE_MODULE_PATH`.

I have been able to have the build fall back to the pkg-config mechanism with [this patch](https://github.com/NixOS/nixpkgs/blob/cd4e0acd76f1a2344e4cc07fdca78206a14a7eb3/pkgs/by-name/me/megacmd/no-vcpkg.test), however it fails to find `crytpopp`. I think this is a possible bug in the `cryptopp` derivation where `libcryptopp.pc` does not appear in the output.

I am working on this in [this branch](https://github.com/lunik1/nixpkgs/tree/megacmd-v2.0.0) ([progress as of writing this](https://github.com/NixOS/nixpkgs/commit/cd4e0acd76f1a2344e4cc07fdca78206a14a7eb3)).

Maybe this update will have to wait for #330859
