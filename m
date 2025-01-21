From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldb: fix cross-compile
Date: Tue, 21 Jan 2025 12:56:21 +0000
Message-ID: <375484.rc1923682816@nixpkgs.nixlore.dev>
In-Reply-To: <375484.rc1923667934@nixpkgs.nixlore.dev>
References: <375484@nixpkgs.nixlore.dev> <375484.rc1923667934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375484#discussion_r1923682816
X-GitHub-Login: patryk4815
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

already PR for upstream https://github.com/llvm/llvm-project/pull/123735
