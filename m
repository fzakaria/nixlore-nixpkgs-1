From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `torch` + `mkl` fails with `RPATH_CHANGE could not write new RPATH`
Date: Sun, 18 Aug 2024 18:41:15 +0000
Message-ID: <269271.c2295353194@nixpkgs.nixlore.dev>
In-Reply-To: <269271@nixpkgs.nixlore.dev>
References: <269271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269271#issuecomment-2295353194
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I was able to successfully build `torch` with `mkl` by  applying the following patch:
```diff
diff --git a/cmake/public/mkl.cmake b/cmake/public/mkl.cmake
index 68bf1b9..4963f22 100644
--- a/cmake/public/mkl.cmake
+++ b/cmake/public/mkl.cmake
@@ -15,9 +15,3 @@ foreach(MKL_LIB IN LISTS MKL_LIBRARIES)
     endif()
   endif()
 endforeach()
-
-# TODO: This is a hack, it will not pick up architecture dependent
-# MKL libraries correctly; see https://github.com/pytorch/pytorch/issues/73008
-set_property(
-  TARGET caffe2::mkl PROPERTY INTERFACE_LINK_DIRECTORIES
-  ${MKL_ROOT}/lib ${MKL_ROOT}/lib/intel64 ${MKL_ROOT}/lib/intel64_win ${MKL_ROOT}/lib/win-x64)
```
Not sure, if this issue could be worked around in some other way, so I opened an issue with upstream.
See, https://github.com/pytorch/pytorch/issues/133823.

You may also need to apply PR #334941 that fixes the MKL build of magma.
