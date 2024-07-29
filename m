From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.{torch,torch-bin}: 2.3.1 -> 2.4.0
Date: Mon, 29 Jul 2024 08:13:17 +0000
Message-ID: <329836.rc1694786944@nixpkgs.nixlore.dev>
In-Reply-To: <329836.patch.1b6efd0fca4d@nixpkgs.nixlore.dev>
References: <329836@nixpkgs.nixlore.dev> <329836.patch.1b6efd0fca4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329836#discussion_r1694786944
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix

```

  file INSTALL cannot make directory
  "/nix/store/747rhv8hh2w8kqwyni7jcfqzxpldxxcv-python3-3.11.9/lib/python3.11/site-packages/caffe2":
```
Well I'd guess something must be passing the wrong installation prefix. Specifically something in there looks at `sys.executable` in `python` (or something equivalent) and piggybacks it into some of the install prefixes. Grepping the source, I see there's `TORCH_INSTALL_LIB_DIR` which I guess is always relative and shouldn't result in this error. Grepping for caffe2, there's nothing interesting either:
```
❯ ag 'install.*/caffe2'
scripts/onnx/install.sh
36:pip install -r "$top_dir/caffe2/requirements.txt"

scripts/onnx/install-develop.sh
16:pip install -r "$top_dir/caffe2/requirements.txt"

setup.py
723:        # tmp_install/lib/pythonM.m/site-packages/caffe2/python/

caffe2/CMakeLists.txt
1920:  install(DIRECTORY ${CMAKE_BINARY_DIR}/caffe2 DESTINATION ${PYTHON_LIB_REL_PATH}

cmake/Codegen.cmake
44:install(DIRECTORY ${CMAKE_CURRENT_LIST_DIR}/../caffe2
52:install(FILES ${CMAKE_BINARY_DIR}/caffe2/core/macros.h
```
There's `tools/setup_helpers/cmake.py ` setting `CMAKE_INSTALL_PREFIX`
