From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pytorch-pfn-extras: 0.7.7 -> 0.8.0
Date: Sun, 17 Nov 2024 03:24:04 +0000
Message-ID: <356145.c2480908485@nixpkgs.nixlore.dev>
In-Reply-To: <356145@nixpkgs.nixlore.dev>
References: <356145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356145#issuecomment-2480908485
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

currently failing on master:
```
[30/31] clang++ -MMD -MF /private/tmp/nix-build-python3.12-torchvision-0.20.1.drv-0/source/build/temp.macosx-11.0-arm64-cpython-312/private/tmp/nix-build-python3.12-torchvision-0.20.1.drv-0/source/torchvision/csrc/ops/roi_pool.o.d -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -I/nix/store/83snkyiw8zw1vkz40yb9cqpdiwlf0hd2-libxcrypt-4.4.36/include -I/private/tmp/nix-build-python3.12-torchvision-0.20.1.drv-0/source/torchvision/csrc -I/nix/store/zmgaz729azdbqn50c0xdcjy10210absf-python3.12-torch-2.5.1/lib/python3.12/site-packages/torch/include -I/nix/store/zmgaz729azdbqn50c0xdcjy10210absf-python3.12-torch-2.5.1/lib/python3.12/site-packages/torch/include/torch/csrc/api/include -I/nix/store/zmgaz729azdbqn50c0xdcjy10210absf-python3.12-torch-2.5.1/lib/python3.12/site-packages/torch/include/TH -I/nix/store/zmgaz729azdbqn50c0xdcjy10210absf-python3.12-torch-2.5.1/lib/python3.12/site-packages/torch/include/THC -I/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/include/python3.12 -c -c /private/tmp/nix-build-python3.12-torchvision-0.20.1.drv-0/source/torchvision/csrc/ops/roi_pool.cpp -o /private/tmp/nix-build-python3.12-torchvision-0.20.1.drv-0/source/build/temp.macosx-11.0-arm64-cpython-312/private/tmp/nix-build-python3.12-torchvision-0.20.1.drv-0/source/torchvision/csrc/ops/roi_pool.o -g0 -DTORCH_API_INCLUDE_EXTENSION_H '-DPYBIND11_COMPILER_TYPE="_clang"' '-DPYBIND11_STDLIB="_libcpp"' '-DPYBIND11_BUILD_ABI="_cxxabi1002"' -DTORCH_EXTENSION_NAME=_C -D_GLIBCXX_USE_CXX11_ABI=0 -std=c++17
clang-16: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
ninja: build stopped: subcommand failed.
Traceback (most recent call last):
  File "/nix/store/zmgaz729azdbqn50c0xdcjy10210absf-python3.12-torch-2.5.1/lib/python3.12/site-packages/torch/utils/cpp_extension.py", line 2104, in _run_ninja_build
    subprocess.run(
  File "/nix/store/zyak8iqzh1ww83qa4sqwwz3qax0lrky7-python3-3.12.7/lib/python3.12/subprocess.py", line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['ninja', '-v']' returned non-zero exit status 1.

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.12-torchvision-0.20.1.drv-0/source/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 575, in <module>
    setup(
  File "/nix/store/6j83w4c2qdigqia0vwx14d5zzg3q471y-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/__init__.py", line 117, in setup
    return distutils.core.setup(**attrs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/6j83w4c2qdigqia0vwx14d5zzg3q471y-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/_distutils/core.py", line 183, in setup
    return run_commands(dist)
           ^^^^^^^^^^^^^^^^^^
  File "/nix/store/6j83w4c2qdigqia0vwx14d5zzg3q471y-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/_distutils/core.py", line 199, in run_commands
    dist.run_commands()
  File "/nix/store/6j83w4c2qdigqia0vwx14d5zzg3q471y-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py", line 954, in run_commands
    self.run_command(cmd)
  File "/nix/store/6j83w4c2qdigqia0vwx14d5zzg3q471y-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/dist.py", line 950, in run_command
    super().run_command(command)
  File "/nix/store/6j83w4c2qdigqia0vwx14d5zzg3q471y-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py", line 973, in run_command
    cmd_obj.run()
  File "/nix/store/6j83w4c2qdigqia0vwx14d5zzg3q471y-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/command/bdist_wheel.py", line 398, in run
    self.run_command("build")
  File "/nix/store/6j83w4c2qdigqia0vwx14d5zzg3q471y-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py", line 316, in run_command
    self.distribution.run_command(command)
  File "/nix/store/6j83w4c2qdigqia0vwx14d5zzg3q471y-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/dist.py", line 950, in run_command
    super().run_command(command)
  File "/nix/store/6j83w4c2qdigqia0vwx14d5zzg3q471y-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py", line 973, in run_command
    cmd_obj.run()
  File "/nix/store/6j83w4c2qdigqia0vwx14d5zzg3q471y-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/_distutils/command/build.py", line 135, in run
    self.run_command(cmd_name)
  File "/nix/store/6j83w4c2qdigqia0vwx14d5zzg3q471y-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/_distutils/cmd.py", line 316, in run_command
    self.distribution.run_command(command)
  File "/nix/store/6j83w4c2qdigqia0vwx14d5zzg3q471y-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/dist.py", line 950, in run_command
    super().run_command(command)
  File "/nix/store/6j83w4c2qdigqia0vwx14d5zzg3q471y-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py", line 973, in run_command
    cmd_obj.run()
  File "/nix/store/6j83w4c2qdigqia0vwx14d5zzg3q471y-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/command/build_ext.py", line 98, in run
    _build_ext.run(self)
  File "/nix/store/6j83w4c2qdigqia0vwx14d5zzg3q471y-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/_distutils/command/build_ext.py", line 359, in run
    self.build_extensions()
  File "/nix/store/zmgaz729azdbqn50c0xdcjy10210absf-python3.12-torch-2.5.1/lib/python3.12/site-packages/torch/utils/cpp_extension.py", line 868, in build_extensions
    build_ext.build_extensions(self)
  File "/nix/store/6j83w4c2qdigqia0vwx14d5zzg3q471y-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/_distutils/command/build_ext.py", line 476, in build_extensions
    self._build_extensions_serial()
  File "/nix/store/6j83w4c2qdigqia0vwx14d5zzg3q471y-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/_distutils/command/build_ext.py", line 502, in _build_extensions_serial
    self.build_extension(ext)
  File "/nix/store/6j83w4c2qdigqia0vwx14d5zzg3q471y-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/command/build_ext.py", line 263, in build_extension
    _build_ext.build_extension(self, ext)
  File "/nix/store/6j83w4c2qdigqia0vwx14d5zzg3q471y-python3.12-setuptools-75.1.0/lib/python3.12/site-packages/setuptools/_distutils/command/build_ext.py", line 557, in build_extension
    objects = self.compiler.compile(
              ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/zmgaz729azdbqn50c0xdcjy10210absf-python3.12-torch-2.5.1/lib/python3.12/site-packages/torch/utils/cpp_extension.py", line 681, in unix_wrap_ninja_compile
    _write_ninja_file_and_compile_objects(
  File "/nix/store/zmgaz729azdbqn50c0xdcjy10210absf-python3.12-torch-2.5.1/lib/python3.12/site-packages/torch/utils/cpp_extension.py", line 1784, in _write_ninja_file_and_compile_objects
    _run_ninja_build(
  File "/nix/store/zmgaz729azdbqn50c0xdcjy10210absf-python3.12-torch-2.5.1/lib/python3.12/site-packages/torch/utils/cpp_extension.py", line 2120, in _run_ninja_build
    raise RuntimeError(message) from e
RuntimeError: Error compiling objects for extension
```
