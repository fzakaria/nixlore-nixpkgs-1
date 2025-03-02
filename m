From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sun, 02 Mar 2025 01:25:07 +0000
Message-ID: <367695.c2692503294@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2692503294
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know about this, I set mine to 6900XT (thx for the gfx1100 clue @pshirshov!) and I was able to get much further, much faster!
>  ```
> nixpkgs.config.packageOverrides = pkgs: {
>      rocmPackages_6 = pkgs.rocmPackages_6.gfx1030; # RX6900XT
>    };
>```
> It seems like there is one more failure preventing me

Seems like **there will always** be one more failure for me... :rofl: :sob:

My current one is this from python3.12-tensilelite failing hipblaslt-gfx1030 (trying to rebuild tinygrad)... now trying to wrap my head around it... [some indication of maybe being able to fix it though tricking torch into using some old version of hipBlas/hipBlasLt](https://github.com/ROCm/hipBLASLt/issues/648#issuecomment-2292597777) for my "ancient" card :exploding_head:
```
Compiling source kernels: Launching 32 threads...
Compiling source kernels: Done. (0.8 secs elapsed)
Traceback (most recent call last):
  File "/nix/store/2nqnxjcx4fciypb3hlshfvins2lzpckr-python3.12-tensilelite-unstable-2024-12-10/lib/python3.12/site-packages/Tensile/bin/TensileCreateLibrary", line 43, in <module>
    TensileCreateLibrary()
  File "/nix/store/2nqnxjcx4fciypb3hlshfvins2lzpckr-python3.12-tensilelite-unstable-2024-12-10/lib/python3.12/site-packages/Tensile/TensileCreateLibrary.py", line 1576, in TensileCreateLibrary
    theMasterLibrary = list(masterLibraries.values())[0]
                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^
IndexError: list index out of range
make[2]: *** [library/CMakeFiles/TENSILE_LIBRARY_TARGET.dir/build.make:77: Tensile/library/TensileManifest.txt] Error 1
make[2]: *** Deleting file 'Tensile/library/TensileManifest.txt'
make[2]: Leaving directory '/build/source/build'
make[1]: *** [CMakeFiles/Makefile2:189: library/CMakeFiles/TENSILE_LIBRARY_TARGET.dir/all] Error 2
make[1]: Leaving directory '/build/source/build'
make: *** [Makefile:169: all] Error 2
error: builder for '/nix/store/zscjilhdczvvpa323bs8fh3n5h1dnsc9-hipblaslt-gfx1030-6.3.3.drv' failed with exit code 2;
```
