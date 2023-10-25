From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Wed, 25 Oct 2023 14:41:03 +0000
Message-ID: <263048.rc1371887820@nixpkgs.nixlore.dev>
In-Reply-To: <263048.rc1370925556@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.rc1370925556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1371887820
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -344,17 +344,15 @@ in buildPythonPackage rec {
> [...]
>      # the following are required for tensorboard support
>      pillow six future tensorboard protobuf
> +
> +    # ROCm build and `torch.compile` requires openai-triton
> +    openai-triton
> +
> +    # torch/csrc requires `pybind11` at runtime
> +    pybind11

Actually now I'm not sure.
It might be only for C++ stuff, in which case we can just move pybind11 to -dev's propagated build inputs.

``/nix/store/*-python3.11-torch-2.0.1-dev/include/torch/csrc/Exceptions.h``
```c
#pragma once

#include <exception>
#include <memory>
#include <mutex>
#include <queue>
#include <string>
#include <system_error>

#include <ATen/detail/FunctionTraits.h>
#include <c10/util/C++17.h>
#include <c10/util/Exception.h>
#include <c10/util/StringUtil.h>
#include <pybind11/pybind11.h>
#include <torch/csrc/Export.h>
#include <torch/csrc/jit/runtime/jit_exception.h>
#include <torch/csrc/utils/auto_gil.h>
#include <torch/csrc/utils/cpp_stacktraces.h>
#include <torch/csrc/utils/pybind.h>

#if defined(USE_DISTRIBUTED) && defined(USE_C10D)
#include <torch/csrc/distributed/c10d/exception.h>
#endif

static inline void PyErr_SetString(PyObject* type, const std::string& message) {
```
ugh... time for another local mass rebuild...
