From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: package build-time tools separately
Date: Mon, 19 May 2025 21:19:17 +0000
Message-ID: <404040.c2892285963@nixpkgs.nixlore.dev>
In-Reply-To: <404040@nixpkgs.nixlore.dev>
References: <404040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404040#issuecomment-2892285963
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These aren't the only changes that were needed for me to successfully cross-compile kodi. #403807 is needed, as well as overriding the ffmpeg used by kodi like so:

the fix for ffmpeg (and the other kodi PR you link) has since been merged to master :) if you rebase this PR to a recent-ish master (any commit after the last staging -> master merge, 3-5 days ago), all the pre-requisites build, and then kodi itself (applying the patches from your PR) fails to build like so:
```
$ nix-build -A pkgsCross.aarch64-multiplatform.kodi
... 
       > CMake Error at /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:233 (message):
       >   Could NOT find GIF (missing: GIF_LIBRARY GIF_INCLUDE_DIR)
       > Call Stack (most recent call first):
       >   /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:603 (_FPHSA_FAILURE_MESSAGE)
       >   /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/share/cmake-3.31/Modules/FindGIF.cmake:112 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
       >   tools/depends/native/TexturePacker/src/CMakeLists.txt:18 (find_package)
       >
       >
       > -- Configuring incomplete, errors occurred!
```

this is after TexturePacker & JsonSchemaBuilder are successfully built: it looks like the main kodi derivation wants to build TexturePacker even when you tell it where to find it, if it recognizes that you're cross compiling (i.e.: it looks to be building an aarch64 TexturePacker).

if you'd like to stick with the approach of splitting TexturePacker & JsonSchemaBuilder into their own derivations, we can get this PR into a mergable state by re-adding the `giflib` & associated dependencies you removed from `nativeBuildInputs` back into `buildInputs` (i tried that: it builds) or look for a way to tell Kodi to _not_ build `TexturePacker`.

the alternative of using `buildPackages.kodi` TexturePacker/JsonSchemaBuilder when cross compiling has the advantage that it's less nix code, so probably easier to maintain. but unless one of the kodi package maintainers expresses a preference one way or another, i'm more than happy to sign off on either approach.
