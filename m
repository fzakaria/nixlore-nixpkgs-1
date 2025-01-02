From: "aware70" <aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: init at 0.4.8
Date: Thu, 02 Jan 2025 21:21:03 +0000
Message-ID: <316266.c2568393067@nixpkgs.nixlore.dev>
In-Reply-To: <316266@nixpkgs.nixlore.dev>
References: <316266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316266#issuecomment-2568393067
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @sikmir, the project added by this PR uses `geographiclib` and appears to have a cmake issue since https://github.com/NixOS/nixpkgs/commit/90b3a6a25bbdd5f0db103a76a32d37da34f58813. I was able to work around it with
```nix
(geographiclib.overrideAttrs {
   outputs = [ "out" ];
})
```

Without that change, using
```cmake
find_package(GeographicLib)
```
in the project's cmake configuration produces this error:

```
> CMake Error at /nix/store/1vj70709rlmnldkgcxaj8nl78qa0iw5h-geographiclib-2.5-dev/lib/cmake/GeographicLib/geographiclib-targets.cmake:126 (message):
>   The imported target "GeographicLib::GeographicLib_SHARED" references the
>   file
>
>      "/nix/store/1vj70709rlmnldkgcxaj8nl78qa0iw5h-geographiclib-2.5-dev/lib/libGeographicLib.so.26.1.1"
>
>   but this file does not exist.  Possible reasons include:
>
>   * The file was deleted, renamed, or moved to another location.
>
>   * An install or uninstall procedure did not complete successfully.
>
>   * The installation package was faulty and contained
>
>      "/nix/store/1vj70709rlmnldkgcxaj8nl78qa0iw5h-geographiclib-2.5-dev/lib/cmake/GeographicLib/geographiclib-targets.cmake"
>
>   but not all the files it references.
>
> Call Stack (most recent call first):
>   /nix/store/1vj70709rlmnldkgcxaj8nl78qa0iw5h-geographiclib-2.5-dev/lib/cmake/GeographicLib/geographiclib-config.cmake:55 (include)
>   scwx-qt/scwx-qt.cmake:16 (find_package)
>   scwx-qt/CMakeLists.txt:8 (include)
>
>
> -- Configuring incomplete, errors occurred!
```

I think this may be related to: https://github.com/NixOS/nixpkgs/issues/144170.
