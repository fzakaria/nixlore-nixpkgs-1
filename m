From: "0david0mp" <0david0mp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] addDriverRunpath: init
Date: Mon, 23 Dec 2024 10:17:01 +0000
Message-ID: <269475.c2559370940@nixpkgs.nixlore.dev>
In-Reply-To: <269475@nixpkgs.nixlore.dev>
References: <269475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269475#issuecomment-2559370940
X-GitHub-Login: 0david0mp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi guys, just a question for [PolyMC #1683](https://github.com/PolyMC/PolyMC/pull/1683).  Is it correct?  i've been trying to build it, but it wouldnt.  The problematic code:
```nix
...
    in
      ["--prefix POLLYMC_JAVA_PATHS : ${lib.makeSearchPath "bin/java" jdks}"]
      ++ lib.optionals stdenv.isLinux [
        "--set LD_LIBRARY_PATH ${addDriverRunpath.driverLink}/lib:${lib.makeLibraryPath runtimeLibs}"
        # xorg.xrandr needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
        "--prefix PATH : ${lib.makeBinPath runtimePrograms}"
      ];
...
```

throwing the next error:

```txt
error: evaluation aborted with the following error message: 'Function called without required argument "addDriverRunpath" at /nix/store/k00dg1wvmysx0sjss8rjqs07lbxqg9qn-source/nix/pkg/wrapper.nix:7'
```

I guess they only want a replacement for `addOpenGLRunpath.driverLink`, but the `addDriverRunpath` function needs another argument, doesnt it?

if this is the case i would love to know any alternatives to the deprecated `addOpenGLRunpath.driverLink` approach.  Thanks in advance.
