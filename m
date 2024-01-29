From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brlcad: 7.34.2 -> 7.38.2
Date: Mon, 29 Jan 2024 14:42:54 +0000
Message-ID: <279705.c1914835516@nixpkgs.nixlore.dev>
In-Reply-To: <279705@nixpkgs.nixlore.dev>
References: <279705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279705#issuecomment-1914835516
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This currently fails to build:
>
> ```
> [ 41%] Building CXX object code/CMakeFiles/assimp.dir/AssetLib/HMP/HMPLoader.cpp.o
> [ 41%] Building CXX object code/CMakeFiles/assimp.dir/AssetLib/Irr/IRRMeshLoader.cpp.o
> [ 42%] Building CXX object code/CMakeFiles/assimp.dir/AssetLib/Irr/IRRShared.cpp.o
> 
> -- stderr output is:
> In file included from /build/source/src/other/ext/assetimport/include/assimp/ParsingUtils.h:54,
>                  from /build/source/src/other/ext/assetimport/code/AssetLib/AMF/AMFImporter_Geometry.cpp:45:
> In function 'char_t ai_tolower(char_t) [with char_t = const char*]',
>     inlined from 'void Assimp::AMFImporter::ParseNode_Coordinates(Assimp::XmlNode&)' at /build/source/src/other/ext/assetimport/code/AssetLib/AMF/AMFImporter_Geometry.cpp:168:75:
> /build/source/src/other/ext/assetimport/include/assimp/StringUtils.h:220:53: error: offset '32' outside bounds of constant string [-Werror=array-bounds]
>   220 |     return (in >= (char_t)'A' && in <= (char_t)'Z') ? (char_t)(in + 0x20) : in;
>       |            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~
> cc1plus: all warnings being treated as errors
> make[5]: *** [code/CMakeFiles/assimp.dir/build.make:1042: code/CMakeFiles/assimp.dir/AssetLib/AMF/AMFImporter_Geometry.cpp.o] Error 1
> make[5]: *** Waiting for unfinished jobs....
> make[4]: *** [CMakeFiles/Makefile2:169: code/CMakeFiles/assimp.dir/all] Error 2
> make[3]: *** [Makefile:136: all] Error 2
> 
> CMake Error at /build/source/build/src/other/ext/ASSETIMPORT_BLD-prefix/src/ASSETIMPORT_BLD-stamp/ASSETIMPORT_BLD-build-Release.cmake:47 (message):
>   Stopping after outputting logs.
> 
> 
> make[2]: *** [src/other/ext/CMakeFiles/ASSETIMPORT_BLD.dir/build.make:86: src/other/ext/ASSETIMPORT_BLD-prefix/src/ASSETIMPORT_BLD-stamp/ASSETIMPORT_BLD-build] Error 1
> make[1]: *** [CMakeFiles/Makefile2:13733: src/other/ext/CMakeFiles/ASSETIMPORT_BLD.dir/all] Error 2
> ```
This is now working.
The last remaining error occurs at the very end of the building process (after all the `shrinking`):
```
checking for references to /build/ in /nix/store/rq2hjvfgq2nvh5zxch51ij34rqqdpark-brlcad-7.38.0...
RPATH of binary /nix/store/rq2hjvfgq2nvh5zxch51ij34rqqdpark-brlcad-7.38.0/bin/tclsh contains a forbidden reference to /build/
```
