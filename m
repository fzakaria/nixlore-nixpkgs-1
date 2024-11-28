From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Thu, 28 Nov 2024 04:14:23 +0000
Message-ID: <350069.c2505229426@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#issuecomment-2505229426
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so substituters was indeed the way to go, however, my issues have changed. Now wivrn itself doesn't build. It never got to this stage cause of openvc and onnxruntime. All the cuda packages and those other two I pulled from nix-community.cachix.org

```
building '/nix/store/p0jzrklca3rq697dsj1l5vlbnpqjaqmr-wivrn-0.21.1.drv'...
error: builder for '/nix/store/p0jzrklca3rq697dsj1l5vlbnpqjaqmr-wivrn-0.21.1.drv' failed with exit code 1;
       last 25 log lines:
       > -- Found XKB: /nix/store/i0d0ws5xwix1dvmwp8w1fr4kz61k11x4-libxkbcommon-1.7.0/lib/libxkbcommon.so (found suitable version "1.7.0", minimum required is "0.5.0")
       > -- Found WrapVulkanHeaders: /nix/store/1580k6qby7r99aywz4yad0in1yr33c9i-vulkan-headers-1.3.296.0/include
       > -- Found Python3: /nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/bin/python3.12 (found version "3.12.7") found components: Interpreter
       > -- Found HIDAPI: /nix/store/qaq252qnpfbrv6cg29qlk9sk9sndd18z-hidapi-0.14.0/include/hidapi  found components: any
       > -- Found bluetooth: /nix/store/yza90ijr6jdkpsj67619018ngdykh62l-bluez-5.78/lib/libbluetooth.so
       > -- Found OpenHMD: /nix/store/5m63h7jdx62f2hs0aii3qgg6wx4yz1wc-openhmd-0.3.0/include
       > CMake Warning (dev) at /nix/store/id0x1b6g9rk58896kaamdpriivs3c5x4-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package):
       >   Policy CMP0146 is not set: The FindCUDA module is removed.  Run "cmake
       >   --help-policy CMP0146" for policy details.  Use the cmake_policy command to
       >   set the policy and suppress this warning.
       >
       > Call Stack (most recent call first):
       >   /nix/store/id0x1b6g9rk58896kaamdpriivs3c5x4-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
       >   /nix/store/69jwnrnqrrjdbgxk4cw8359gnjqimmpg-source-patched/CMakeLists.txt:93 (find_package)
       > This warning is for project developers.  Use -Wno-dev to suppress it.
       > 
       > CMake Error at /nix/store/4kb60dy0dg80ww8gh2av4by4vwn8l48k-cmake-3.30.5/share/cmake-3.30/Modules/FindCUDA.cmake:883 (message):
       >   Specify CUDA_TOOLKIT_ROOT_DIR
       > Call Stack (most recent call first):
       >   /nix/store/id0x1b6g9rk58896kaamdpriivs3c5x4-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:86 (find_package)
       >   /nix/store/id0x1b6g9rk58896kaamdpriivs3c5x4-opencv-4.9.0/lib/cmake/opencv4/OpenCVConfig.cmake:108 (find_host_package)
       >   /nix/store/69jwnrnqrrjdbgxk4cw8359gnjqimmpg-source-patched/CMakeLists.txt:93 (find_package)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/p0jzrklca3rq697dsj1l5vlbnpqjaqmr-wivrn-0.21.1.drv'.
error: 1 dependencies of derivation '/nix/store/kbxjjrbhm380mcxbs24z334zmndm55b4-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7i9k8mzi6zf52d7jvg3dnj3vc31svn6f-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ha2mmcagara19pkq9zfqz82sfzyp3r3k-nixos-system-puppypc-25.05.20241119.23e89b7.drv' failed to build
```

Quick edit:
I guess my CPU just wasn't good enough to compile everything in time or something which sucks :/
