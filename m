From: "PierreBeucher" <PierreBeucher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine nvenc error `Cannot load libcuda.so.1`, defaulting to software encoding
Date: Tue, 05 Dec 2023 09:42:21 +0000
Message-ID: <272221.c1840391351@nixpkgs.nixlore.dev>
In-Reply-To: <272221@nixpkgs.nixlore.dev>
References: <272221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272221#issuecomment-1840391351
X-GitHub-Login: PierreBeucher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found an option `cudaSupport` in [`sunshine/default.nix`](https://github.com/NixOS/nixpkgs/blob/80d540bd31fb46283151e7a9824cbb7ed550740a/pkgs/servers/sunshine/default.nix#L47) tried to enable cuda, tried to enable it but it failed:
```
nixpkgs.config.cudaSupport = true;
```
Log outputs:
```
# ...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/cn1qhyk74nbz21s00rzf6awnyifqnqid-sunshine-0.21.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/cn1qhyk74nbz21s00rzf6awnyifqnqid-sunshine-0.21.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/cn1qhyk74nbz21s00rzf6awnyifqnqid-sunshine-0.21.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/cn1qhyk74nbz21s00rzf6awnyifqnqid-sunshine-0.21.0/share/doc/Sunshine -DCMAKE_INSTALL_INFODIR=/nix/store/cn1qhyk74nbz21s00rzf6awnyifqnqid-sunshine-0.21.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/cn1qhyk74nbz21s00rzf6awnyifqnqid-sunshine-0.21.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/cn1qhyk74nbz21s00rzf6awnyifqnqid-sunshine-0.21.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/cn1qhyk74nbz21s00rzf6awnyifqnqid-sunshine-0.21.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/cn1qhyk74nbz21s00rzf6awnyifqnqid-sunshine-0.21.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/cn1qhyk74nbz21s00rzf6awnyifqnqid-sunshine-0.21.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/cn1qhyk74nbz21s00rzf6awnyifqnqid-sunshine-0.21.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/v3p0rlln4cv1hkp506jsn3f1jg3p52n7-binutils-wrapper-2.40/bin/strip -DCMAKE_RANLIB=/nix/store/v3p0rlln4cv1hkp506jsn3f1jg3p52n7-binutils-wrapper-2.40/bin/ranlib -DCMAKE_AR=/nix/store/v3p0rlln4cv1hkp506jsn3f1jg3p52n7-binutils-wrapper-2.40/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/cn1qhyk74nbz21s00rzf6awnyifqnqid-sunshine-0.21.0 -Wno-dev -DCUDA_TOOLKIT_ROOT_DIR=/nix/store/jcmaarfa2mk9qpjipihmk0h4g6my6wnx-cudatoolkit-11.8.0 -DCUDA_HOST_COMPILER=/nix/store/b07vs605q0sn31jnhr1a06mrcmxppl4f-gcc-wrapper-11.4.0/bin/c++ -DCMAKE_CUDA_HOST_COMPILER=/nix/store/b07vs605q0sn31jnhr1a06mrcmxppl4f-gcc-wrapper-11.4.0/bin/c++ -DCUDAToolkit_INCLUDE_DIR=/nix/store/jcmaarfa2mk9qpjipihmk0h4g6my6wnx-cudatoolkit-11.8.0/include -DCUDAToolkit_ROOT=/nix/store/jcmaarfa2mk9qpjipihmk0h4g6my6wnx-cudatoolkit-11.8.0;/nix/store/i0xr8ycrbj6azsvyb6v4qj9fml5yzhq8-cudatoolkit-11.8.0-lib 
-- The C compiler identification is GNU 12.3.0
-- The CXX compiler identification is GNU 12.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/90h6k8ylkgn81k10190v5c9ldyjpzgl9-gcc-wrapper-12.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/90h6k8ylkgn81k10190v5c9ldyjpzgl9-gcc-wrapper-12.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
CMake Warning at cmake/prep/build_version.cmake:56 (MESSAGE):
  : Git not found, cannot find git version
Call Stack (most recent call first):
  CMakeLists.txt:26 (include)


-- Looking for fcntl
-- Looking for fcntl - found
-- Looking for ioctl
-- Looking for ioctl - found
-- Looking for poll
-- Looking for poll - found
-- Looking for getaddrinfo
-- Looking for getaddrinfo - found
-- Looking for getnameinfo
-- Looking for getnameinfo - found
-- Looking for gethostbyname_r
-- Looking for gethostbyname_r - found
-- Looking for gethostbyaddr_r
-- Looking for gethostbyaddr_r - found
-- Looking for inet_pton
-- Looking for inet_pton - found
-- Looking for inet_ntop
-- Looking for inet_ntop - found
-- Performing Test HAS_MSGHDR_FLAGS
-- Performing Test HAS_MSGHDR_FLAGS - Success
-- Check size of socklen_t
-- Check size of socklen_t - done
-- Check size of QOS_FLOWID
-- Check size of QOS_FLOWID - failed
-- Check size of PQOS_FLOWID
-- Check size of PQOS_FLOWID - failed
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE  
-- Found Boost: /nix/store/x1pywcr1cql9r271sl4m6h882hv2mczc-boost-1.81.0-dev/lib/cmake/Boost-1.81.0/BoostConfig.cmake (found suitable version "1.81.0", minimum required is "1.53.0") found components: system thread 
-- Found OpenSSL: /nix/store/k3d7ny5h682kixy91iw7sm653kxyqr8d-openssl-3.0.12/lib/libcrypto.so (found version "3.0.12")  
-- Found PkgConfig: /nix/store/ljrkf0kwgckcy02kdlz8sjdnxb2pwjb4-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2") 
-- Checking for module 'libcurl'
--   Found libcurl, version 8.4.0
-- Found Boost: /nix/store/x1pywcr1cql9r271sl4m6h882hv2mczc-boost-1.81.0-dev/lib/cmake/Boost-1.81.0/BoostConfig.cmake (found version "1.81.0") found components: locale log filesystem program_options 
-- Looking for a CUDA compiler
-- Looking for a CUDA compiler - /nix/store/jcmaarfa2mk9qpjipihmk0h4g6my6wnx-cudatoolkit-11.8.0/bin/nvcc
-- Looking for a CUDA host compiler - /nix/store/b07vs605q0sn31jnhr1a06mrcmxppl4f-gcc-wrapper-11.4.0/bin/c++
-- The CUDA compiler identification is NVIDIA 11.8.89
-- Detecting CUDA compiler ABI info
-- Detecting CUDA compiler ABI info - done
-- Check for working CUDA compiler: /nix/store/jcmaarfa2mk9qpjipihmk0h4g6my6wnx-cudatoolkit-11.8.0/bin/nvcc - skipped
-- Detecting CUDA compile features
-- Detecting CUDA compile features - done
-- CUDA Compiler Version: 11.8.89
-- CUDA Architectures: 35;50;52;60;61;62;70;75;80;86;90
-- Checking for module 'libdrm'
--   Found libdrm, version 2.4.117
-- Found LIBDRM: /nix/store/bvg3cgclpcz6qa8p4l3pj8paqwikiksq-libdrm-2.4.117/lib/libdrm.so  
-- Checking for module 'libcap'
--   Found libcap, version 2.69
-- Found LIBCAP: /nix/store/8bzgq1kprz2cxar7kvhscjgqnjhbd0i8-libcap-2.69-lib/lib/libcap.so  
-- Found Wayland: /nix/store/y3i4dfxcs1blghaj4bvdxng6la44l8rz-wayland-1.22.0/lib/libwayland-client.so;/nix/store/y3i4dfxcs1blghaj4bvdxng6la44l8rz-wayland-1.22.0/lib/libwayland-server.so;/nix/store/y3i4dfxcs1blghaj4bvdxng6la44l8rz-wayland-1.22.0/lib/libwayland-egl.so;/nix/store/y3i4dfxcs1blghaj4bvdxng6la44l8rz-wayland-1.22.0/lib/libwayland-cursor.so   
wayland-scanner private-code /build/source/third-party/wayland-protocols/unstable/xdg-output/xdg-output-unstable-v1.xml /build/source/build/generated-src/xdg-output-unstable-v1.c
wayland-scanner client-header /build/source/third-party/wayland-protocols/unstable/xdg-output/xdg-output-unstable-v1.xml /build/source/build/generated-src/xdg-output-unstable-v1.h
wayland-scanner private-code /build/source/third-party/wlr-protocols/unstable/wlr-export-dmabuf-unstable-v1.xml /build/source/build/generated-src/wlr-export-dmabuf-unstable-v1.c
wayland-scanner client-header /build/source/third-party/wlr-protocols/unstable/wlr-export-dmabuf-unstable-v1.xml /build/source/build/generated-src/wlr-export-dmabuf-unstable-v1.h
-- Found X11: /nix/store/nzw7krhdm0ijbfmskvqrzw9nabqygv18-xorgproto-2023.2/include   
-- Looking for XOpenDisplay in /nix/store/b7pb0mmcwjp973nj8gcaa2fnmqxckc8q-libX11-1.8.7/lib/libX11.so;/nix/store/qyyw5j9xn5mnjlv5f469h12clp4wdj7b-libXext-1.3.5/lib/libXext.so
-- Looking for XOpenDisplay in /nix/store/b7pb0mmcwjp973nj8gcaa2fnmqxckc8q-libX11-1.8.7/lib/libX11.so;/nix/store/qyyw5j9xn5mnjlv5f469h12clp4wdj7b-libXext-1.3.5/lib/libXext.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Looking for IceConnectionNumber in ICE
-- Looking for IceConnectionNumber in ICE - found
-- Checking for module 'appindicator3-0.1'
--   Found appindicator3-0.1, version 12.10.0
-- Checking for module 'libnotify'
--   Found libnotify, version 0.8.3
-- Configuring done (15.1s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025
    CUDAToolkit_INCLUDE_DIR
    CUDAToolkit_ROOT
    CUDA_HOST_COMPILER
    CUDA_TOOLKIT_ROOT_DIR


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
building
build flags: -j4 SHELL=/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/bash
[  6%] Building C object third-party/miniupnp/miniupnpc/CMakeFiles/libminiupnpc-static.dir/src/miniupnpc.c.o
# [...]
[100%] Linking CXX executable sunshine
/nix/store/1fn92b0783crypjcxvdv6ycmvi27by0j-binutils-2.40/bin/ld: /nix/store/2gjifw9iylbkiv56jyvfi2ybyc0ivibi-icu4c-73.2/lib/libicuuc.so.73: undefined reference to `std::condition_variable::wait(std::unique_lock<std::mutex>&)@GLIBCXX_3.4.30'
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/sunshine.dir/build.make:772: sunshine-0.21.0] Error 1
make[1]: *** [CMakeFiles/Makefile2:137: CMakeFiles/sunshine.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
error: builder for '/nix/store/3n6hbprp7rs4zx0yp4i3mb4zr0qahqcp-sunshine-0.21.0.drv' failed with exit code 2
```
