From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tinygrad: 0.9.0 -> 0.9.2
Date: Wed, 18 Sep 2024 20:06:29 +0000
Message-ID: <342231.rc1765654446@nixpkgs.nixlore.dev>
In-Reply-To: <342231.rc1765501307@nixpkgs.nixlore.dev>
References: <342231@nixpkgs.nixlore.dev> <342231.rc1765501307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342231#discussion_r1765654446
X-GitHub-Login: GaetanLepage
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

Would you be interested in having that @wozeparrot ? If so I can make a PR.
