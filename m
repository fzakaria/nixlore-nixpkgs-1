From: "athyfr" <athyfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: obs-backgroundremoval fails to build with CUDA enabled
Date: Fri, 20 Jun 2025 20:32:05 +0000
Message-ID: <335605.c2992710164@nixpkgs.nixlore.dev>
In-Reply-To: <335605@nixpkgs.nixlore.dev>
References: <335605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335605#issuecomment-2992710164
X-GitHub-Login: athyfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like [#414647](https://github.com/NixOS/nixpkgs/pull/414647) fixes this. Alternatively setting the additional `cmakeFlags = [ "-DCUDA_TOOLKIT_ROOT_DIR=${cudaPackages.cudatoolkit}" ];` (via `overrideAttrs`) also avoids this issue.

Trying the CMake flag (replacing `cudaPackages.cudatoolkit` with `pkgs.cudatoolkit`), it doesn't seem to work:
CMake error log
```
obs-backgroundremoval> CMake Error at /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/share/cmake-3.31/Modules/FetchContent.cmake:1918 (message):
obs-backgroundremoval> [ 11%] Creating directories for 'onnxruntime-populate'
obs-backgroundremoval> [ 22%] Performing download step (download, verify and extract) for 'onnxruntime-populate'
obs-backgroundremoval> -- Downloading...
obs-backgroundremoval>    dst='/build/source/build/_deps/onnxruntime-subbuild/onnxruntime-populate-prefix/src/onnxruntime-linux-x64-gpu-1.17.1.tgz'
obs-backgroundremoval>    timeout='none'
obs-backgroundremoval>    inactivity timeout='none'
obs-backgroundremoval> -- Using src='https://github.com/microsoft/onnxruntime/releases/download/v1.17.1/onnxruntime-linux-x64-gpu-1.17.1.tgz'
obs-backgroundremoval> -- Retrying...
obs-backgroundremoval> -- Using src='https://github.com/microsoft/onnxruntime/releases/download/v1.17.1/onnxruntime-linux-x64-gpu-1.17.1.tgz'
obs-backgroundremoval> -- Retry after 5 seconds (attempt #2) ...
obs-backgroundremoval> -- Using src='https://github.com/microsoft/onnxruntime/releases/download/v1.17.1/onnxruntime-linux-x64-gpu-1.17.1.tgz'
obs-backgroundremoval> -- Retry after 5 seconds (attempt #3) ...
obs-backgroundremoval> -- Using src='https://github.com/microsoft/onnxruntime/releases/download/v1.17.1/onnxruntime-linux-x64-gpu-1.17.1.tgz'
obs-backgroundremoval> -- Retry after 15 seconds (attempt #4) ...
obs-backgroundremoval> -- Using src='https://github.com/microsoft/onnxruntime/releases/download/v1.17.1/onnxruntime-linux-x64-gpu-1.17.1.tgz'
obs-backgroundremoval> -- Retry after 60 seconds (attempt #5) ...
obs-backgroundremoval> -- Using src='https://github.com/microsoft/onnxruntime/releases/download/v1.17.1/onnxruntime-linux-x64-gpu-1.17.1.tgz'
obs-backgroundremoval> CMake Error at onnxruntime-subbuild/onnxruntime-populate-prefix/src/onnxruntime-populate-stamp/download-onnxruntime-populate.cmake:163 (message):
obs-backgroundremoval>   Each download failed!
obs-backgroundremoval>     error: downloading 'https://github.com/microsoft/onnxruntime/releases/download/v1.17.1/onnxruntime-linux-x64-gpu-1.17.1.tgz' failed
obs-backgroundremoval>           status_code: 6
obs-backgroundremoval>           status_string: "Could not resolve hostname"
obs-backgroundremoval>           log:
obs-backgroundremoval>           --- LOG BEGIN ---
obs-backgroundremoval>           Could not resolve host: github.com
obs-backgroundremoval>   shutting down connection #0
obs-backgroundremoval>           --- LOG END ---
obs-backgroundremoval>           error: downloading 'https://github.com/microsoft/onnxruntime/releases/download/v1.17.1/onnxruntime-linux-x64-gpu-1.17.1.tgz' failed
obs-backgroundremoval>           status_code: 6
obs-backgroundremoval>           status_string: "Could not resolve hostname"
obs-backgroundremoval>           log:
obs-backgroundremoval>           --- LOG BEGIN ---
obs-backgroundremoval>           Could not resolve host: github.com
obs-backgroundremoval>   shutting down connection #0
obs-backgroundremoval>           --- LOG END ---
obs-backgroundremoval>           error: downloading 'https://github.com/microsoft/onnxruntime/releases/download/v1.17.1/onnxruntime-linux-x64-gpu-1.17.1.tgz' failed
obs-backgroundremoval>           status_code: 6
obs-backgroundremoval>           status_string: "Could not resolve hostname"
obs-backgroundremoval>           log:
obs-backgroundremoval>           --- LOG BEGIN ---
obs-backgroundremoval>           Could not resolve host: github.com
obs-backgroundremoval>   shutting down connection #0
obs-backgroundremoval>           --- LOG END ---
obs-backgroundremoval>           error: downloading 'https://github.com/microsoft/onnxruntime/releases/download/v1.17.1/onnxruntime-linux-x64-gpu-1.17.1.tgz' failed
obs-backgroundremoval>           status_code: 6
obs-backgroundremoval>           status_string: "Could not resolve hostname"
obs-backgroundremoval>           log:
obs-backgroundremoval>           --- LOG BEGIN ---
obs-backgroundremoval>           Could not resolve host: github.com
obs-backgroundremoval>   shutting down connection #0
obs-backgroundremoval>           --- LOG END ---
obs-backgroundremoval>           error: downloading 'https://github.com/microsoft/onnxruntime/releases/download/v1.17.1/onnxruntime-linux-x64-gpu-1.17.1.tgz' failed
obs-backgroundremoval>           status_code: 6
obs-backgroundremoval>           status_string: "Could not resolve hostname"
obs-backgroundremoval>           log:
obs-backgroundremoval>           --- LOG BEGIN ---
obs-backgroundremoval>           Could not resolve host: github.com
obs-backgroundremoval>   shutting down connection #0
obs-backgroundremoval>           --- LOG END ---
obs-backgroundremoval>           error: downloading 'https://github.com/microsoft/onnxruntime/releases/download/v1.17.1/onnxruntime-linux-x64-gpu-1.17.1.tgz' failed
obs-backgroundremoval>           status_code: 6
obs-backgroundremoval>           status_string: "Could not resolve hostname"
obs-backgroundremoval>           log:
obs-backgroundremoval>           --- LOG BEGIN ---
obs-backgroundremoval>           Could not resolve host: github.com
obs-backgroundremoval>   shutting down connection #0
obs-backgroundremoval>           --- LOG END ---
obs-backgroundremoval> make[2]: *** [CMakeFiles/onnxruntime-populate.dir/build.make:100: onnxruntime-populate-prefix/src/onnxruntime-populate-stamp/onnxruntime-populate-download] Error 1
obs-backgroundremoval> make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/onnxruntime-populate.dir/all] Error 2
obs-backgroundremoval> make: *** [Makefile:91: all] Error 2
obs-backgroundremoval> 
obs-backgroundremoval> CMake Error at /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/share/cmake-3.31/Modules/FetchContent.cmake:1918 (message):
obs-backgroundremoval>   Build step for onnxruntime failed: 2
obs-backgroundremoval> Call Stack (most recent call first):
obs-backgroundremoval>   /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/share/cmake-3.31/Modules/FetchContent.cmake:1609 (__FetchContent_populateSubbuild)
obs-backgroundremoval>   /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/share/cmake-3.31/Modules/FetchContent.cmake:2145:EVAL:2 (__FetchContent_doPopulation)
obs-backgroundremoval>   /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/share/cmake-3.31/Modules/FetchContent.cmake:2145 (cmake_language)
obs-backgroundremoval>   /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/share/cmake-3.31/Modules/FetchContent.cmake:2384 (__FetchContent_Populate)
obs-backgroundremoval>   cmake/FetchOnnxruntime.cmake:53 (FetchContent_MakeAvailable)
obs-backgroundremoval>   CMakeLists.txt:61 (include)
obs-backgroundremoval> 
obs-backgroundremoval> -- Configuring incomplete, errors occurred!
obs-backgroundremoval>   Build step for onnxruntime failed: 2
obs-backgroundremoval> Call Stack (most recent call first):
obs-backgroundremoval>   /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/share/cmake-3.31/Modules/FetchContent.cmake:1609 (__FetchContent_populateSubbuild)
obs-backgroundremoval>   /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/share/cmake-3.31/Modules/FetchContent.cmake:2145:EVAL:2 (__FetchContent_doPopulation)
obs-backgroundremoval>   /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/share/cmake-3.31/Modules/FetchContent.cmake:2145 (cmake_language)
obs-backgroundremoval>   /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/share/cmake-3.31/Modules/FetchContent.cmake:2384 (__FetchContent_Populate)
obs-backgroundremoval>   cmake/FetchOnnxruntime.cmake:53 (FetchContent_MakeAvailable)
obs-backgroundremoval>   CMakeLists.txt:61 (include)
obs-backgroundremoval> 
obs-backgroundremoval> -- Configuring incomplete, errors occurred!
```
