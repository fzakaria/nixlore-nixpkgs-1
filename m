From: "henryrgithub" <henryrgithub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 01 Jan 2025 04:41:11 +0000
Message-ID: <367695.c2566844200@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2566844200
X-GitHub-Login: henryrgithub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your feedback on my last gaffe, LunNova! I'm still trying to get this to build on and off (same flake, just building ~~torch~~ torchWithRocm now).

My build is failing on hipblaslt in buildPhase, right after "Built target MatrixTransformKernels". There are a number of warnings, but in the end the process is killed while making TensileManifest.txt. I haven't dug dug in any further yet, and was wondering if I was doing anything as obviously wrong as last time.

```
Loading Logics...: Launching 12 threads...
Loading Logics...: Done. (0.2 secs elapsed)
make[2]: *** [library/CMakeFiles/TENSILE_LIBRARY_TARGET.dir/build.make:77: Tensile/library/TensileManifest.txt] Killed
make[2]: Leaving directory '/build/source/build'
make[1]: *** [CMakeFiles/Makefile2:164: library/CMakeFiles/TENSILE_LIBRARY_TARGET.dir/all] Error 2
make[1]: Leaving directory '/build/source/build'
make: *** [Makefile:169: all] Error 2
```
