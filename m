From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldb: fix cross-compile
Date: Wed, 22 Jan 2025 11:28:11 +0000
Message-ID: <375484.rc1925161580@nixpkgs.nixlore.dev>
In-Reply-To: <375484.rc1923667934@nixpkgs.nixlore.dev>
References: <375484@nixpkgs.nixlore.dev> <375484.rc1923667934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375484#discussion_r1925161580
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lldb/fix-cross-python.patch b/pkgs/development/compilers/llvm/common/lldb/fix-cross-python.patch
> @@ -0,0 +1,28 @@
> [...]
> ++    if(DEFINED ENV{_PYTHON_HOST_PLATFORM} and DEFINED ENV{_PYTHON_SYSCONFIGDATA_NAME})
> ++      set(LLDB_USE_HOST_PYTHON TRUE)
> ++    endif()
> ++  endif()
> ++
> +   foreach(var LLDB_PYTHON_RELATIVE_PATH LLDB_PYTHON_EXE_RELATIVE_PATH LLDB_PYTHON_EXT_SUFFIX)
> +-    if(NOT DEFINED ${var} AND NOT CMAKE_CROSSCOMPILING)
> ++    if(NOT DEFINED ${var} AND LLDB_USE_HOST_PYTHON)

Fantastic! Please add the URL in either the patch file or a comment in the Nix file that uses it.
