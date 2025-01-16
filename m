From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satdump: init at 1.2.2
Date: Thu, 16 Jan 2025 04:53:32 +0000
Message-ID: <369540.rc1917749399@nixpkgs.nixlore.dev>
In-Reply-To: <369540.rc1917387021@nixpkgs.nixlore.dev>
References: <369540@nixpkgs.nixlore.dev> <369540.rc1917387021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369540#discussion_r1917749399
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satdump/package.nix b/pkgs/by-name/sa/satdump/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  jemalloc,
> +  volk,
> +  nng,
> +  curl,
> +  # Optional dependencies
> +  withZIQRecordingCompression ? true,
> +  zstd,
> +  withGUI ? true,

> I can see SatDump being used in more embedded-ish applications where disk space may actually matter

I decided to try to measure the closure size of the dependencies you are concerned about. The full derivation, including all of the dependencies, is 7.53 MiB. I'll agree that `withGUI` makes sense to keep; disabling it should reduce the closure size by about 3 MiB... if it built correctly:

```
❯ nix build /nix/store/g23w6778khi5w333lgbfk7fcqy65cjys-satdump-1.2.2.drv^*
error: builder for '/nix/store/g23w6778khi5w333lgbfk7fcqy65cjys-satdump-1.2.2.drv' failed with exit code 1;
       last 25 log lines:
       > -- Found JEMALLOC headers: /nix/store/5nmvrb919gjjjdqy5xp3rb049ksmgbiz-jemalloc-5.3.0/include
       > -- Checking for module 'volk'
       > --   Found volk, version 3.1
       > -- Performing Test VOLK_HAS_ALLOC
       > -- Performing Test VOLK_HAS_ALLOC - Success
       > -- Found ZLIB: /nix/store/cqlaa2xf6lslnizyj9xqa8j0ii1yqw0x-zlib-1.3.1/lib/libz.so (found version "1.3.1")
       > -- Found PNG: /nix/store/ayk2mh02j7wrvgx17155xcwvpmgrzzka-libpng-apng-1.6.43/lib/libpng.so (found version "1.6.43")
       > -- Checking for module 'fftw3f'
       > --   Found fftw3f, version 3.3.10
       > -- Found CURL: /nix/store/8yfak7dis3yqqls4mclzp5jb1ic2jzab-curl-8.11.0/lib/libcurl.so (found version "8.11.0")
       > -- Building with curl!
       > -- Performing Test VOLK_HAS_volk_32fc_x2_add_32fc
       > -- Performing Test VOLK_HAS_volk_32fc_x2_add_32fc - Success
       > Building the GUI
       > Building GUI with OpenGL
       > CMake Error at /nix/store/38cffsqqx823crf1i4bcf6zz1qz1hgpd-cmake-3.30.5/share/cmake-3.30/Modules/FindPackageHandleStandardArgs.cmake:233 (message):
       >   Could NOT find OpenGL (missing: OPENGL_opengl_LIBRARY OPENGL_glx_LIBRARY
       >   OPENGL_INCLUDE_DIR)
       > Call Stack (most recent call first):
       >   /nix/store/38cffsqqx823crf1i4bcf6zz1qz1hgpd-cmake-3.30.5/share/cmake-3.30/Modules/FindPackageHandleStandardArgs.cmake:603 (_FPHSA_FAILURE_MESSAGE)
       >   /nix/store/38cffsqqx823crf1i4bcf6zz1qz1hgpd-cmake-3.30.5/share/cmake-3.30/Modules/FindOpenGL.cmake:579 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
       >   src-ui/CMakeLists.txt:28 (find_package)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/g23w6778khi5w333lgbfk7fcqy65cjys-satdump-1.2.2.drv'.
```

This is my point: adding all these options means a lot more testing is required. This is your first contribution to nixpkgs. Be warned: you do _not_ want to add unnecessary maintenance burden on yourself unless you have a good reason to (i.e. you are actually making the embedded devices in question).

Side note: what embedded devices are you thinking of that run NixOS or linux in general? A raspberry pi compute module or similar would be using an SD card on the order of about a dozen gigabytes, so shaving a few MiB shouldn't matter.
