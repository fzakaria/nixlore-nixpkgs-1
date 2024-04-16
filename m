From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python-qt: 3.4.2 -> 3.5.1
Date: Tue, 16 Apr 2024 12:00:37 +0000
Message-ID: <302361.rc1567235818@nixpkgs.nixlore.dev>
In-Reply-To: <302361.rc1567163042@nixpkgs.nixlore.dev>
References: <302361@nixpkgs.nixlore.dev> <302361.rc1567163042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302361#discussion_r1567235818
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/python-qt/default.nix b/pkgs/development/libraries/python-qt/default.nix
> @@ -50,6 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "PYTHON_VERSION=3.${python3.sourceVersion.minor}"
>    ];
>  
> +  makeFlags = lib.optional stdenv.isDarwin "LDFLAGS=-Wl,-install_name,$(out)/lib/libPythonQt-Qt5-Python${python3.version}.dylib";

Thanks for the help, I'm totally lost here 😅
But this is still not working for another package which depends on python-qt, and is not yet in nixpkgs:
```
> 1/1 Test #1: nodes ............................Subprocess aborted***Exception:   0.41 sec
       > dyld[93368]: Library not loaded: libPythonQt-Qt5-Python3.11.3.dylib
       >   Referenced from: <AE2EB1A4-62B5-361B-9879-B5E9EA63EC35> /private/tmp/nix-build-gepetto-viewer-5.0.0.drv-0/source/build/tests/nodes
       >   Reason: tried: '/libPythonQt-Qt5-Python3.11.3.dylib' (no such file), 'libPythonQt-Qt5-Python3.11.3.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OSlibPythonQt-Qt5-Python3.11.3.dylib' (no such file), 'libPythonQt-Qt5-Python3.11.3.dylib' (no such file), '/usr/local/lib/libPythonQt-Qt5-Python3.11.3.dylib' (no such file), '/usr/lib/libPythonQt-Qt5-Python3.11.3.dylib' (no such file, not in dyld cache), '/libPythonQt-Qt5-Python3.11.3.dylib' (no such file), '/private/tmp/nix-build-gepetto-viewer-5.0.0.drv-0/source/build/tests/libPythonQt-Qt5-Python3.11.3.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/private/tmp/nix-build-gepetto-viewer-5.0.0.drv-0/source/build/tests/libPythonQt-Qt5-Python3.11.3.dylib' (no such file), '/private/tmp/nix-build-gepetto-viewer-5.0.0.drv-0/source/build/tests/libPythonQt-Qt5-Python3.11.3.dylib' (no such file), '/usr/local/lib/libPythonQt-Qt5-Python3.11.3.dylib' (no such file), '/usr/lib/libPythonQt-Qt5-Python3.11.3.dylib' (no such file, not in dyld cache)t
 ```
 So I'm trying to do this in fixup instead:
 ```
python-qt> Running phase: fixupPhase
python-qt> + otool -D /nix/store/81nzbhbabxhjyb3qsdcs0qc49wr6iz5k-python-qt-3.5.0/lib/libPythonQt-Qt5-Python3.11.3.dylib
python-qt> /nix/store/81nzbhbabxhjyb3qsdcs0qc49wr6iz5k-python-qt-3.5.0/lib/libPythonQt-Qt5-Python3.11.3.dylib:
python-qt> libPythonQt-Qt5-Python3.11.3.dylib
python-qt> + install_name_tool -change libPythonQt-Qt5-Python3.11.3.dylib /nix/store/81nzbhbabxhjyb3qsdcs0qc49wr6iz5k-python-qt-3.5.0/lib/libPythonQt-Qt5-Python3.11.3.dylib /nix/store/81nzbhbabxhjyb3qsdcs0qc49wr6iz5k-python-qt-3.5.0/lib/libPythonQt-Qt5-Python3.11.3.dylib
python-qt> + otool -D /nix/store/81nzbhbabxhjyb3qsdcs0qc49wr6iz5k-python-qt-3.5.0/lib/libPythonQt-Qt5-Python3.11.3.dylib
python-qt> /nix/store/81nzbhbabxhjyb3qsdcs0qc49wr6iz5k-python-qt-3.5.0/lib/libPythonQt-Qt5-Python3.11.3.dylib:
python-qt> libPythonQt-Qt5-Python3.11.3.dylib
```
but no lock so far. I'll keep trying :)
