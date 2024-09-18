From: "wozeparrot" <wozeparrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: 0.9.0 -> 0.9.2
Date: Wed, 18 Sep 2024 23:20:11 +0000
Message-ID: <342231.rc1765869298@nixpkgs.nixlore.dev>
In-Reply-To: <342231.rc1765501307@nixpkgs.nixlore.dev>
References: <342231@nixpkgs.nixlore.dev> <342231.rc1765501307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342231#discussion_r1765869298
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinygrad/fix-dlopen-cuda.patch b/pkgs/development/python-modules/tinygrad/fix-dlopen-cuda.patch
> @@ -1,32 +1,49 @@
> [...]
> -+    raise RuntimeError(f"{name} not found")
> - 
>   _libraries = {}
>  -_libraries['libcuda.so'] = ctypes.CDLL(ctypes.util.find_library('cuda'))
> --_libraries['libnvrtc.so'] = ctypes.CDLL(ctypes.util.find_library('nvrtc'))
> -+_libraries['libcuda.so'] = _try_dlopen('libcuda.so')
> -+_libraries['libnvrtc.so'] = _try_dlopen('libnvrtc.so')
> ++libcuda = None

Yea, should be fine to pr, would need to change in the `autogen_stubs.sh` file. We have a `try_dlopen` thing in autogen but its only used for amd_comgr right now: https://github.com/tinygrad/tinygrad/blob/5a7cb8d5a55bb4f5dc2dcf6dd56cd6bfd3b8f76c/autogen_stubs.sh#L25
