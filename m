From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-webui: 0.3.7 -> 0.3.8
Date: Thu, 11 Jul 2024 20:19:48 +0000
Message-ID: <326337.c2223853221@nixpkgs.nixlore.dev>
In-Reply-To: <326337@nixpkgs.nixlore.dev>
References: <326337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326337#issuecomment-2223853221
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build on Python 3.11 is failing:
```
-- Performing Test COMPILER_SUPPORTS_NO_AVX256_SPLIT
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for chromadb-0.5.3-py3-none-any.whl
  - chroma-hnswlib==0.7.3 not satisfied by version 0.7.5
error: builder for '/nix/store/0svm9gd69lggnb56k1vwacgspc8vgw9p-python3.11-chromadb-0.5.3.drv' failed with exit code 1;
       last 10 log lines:
       > evaling implicit 'postBuild' string hook
       > /build/source/dist /build/source
       > Unpacking to: unpacked/chromadb-0.5.3...OK
       > Repacking wheel as ./chromadb-0.5.3-py3-none-any.whl...OK
       > /build/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for chromadb-0.5.3-py3-none-any.whl
       >   - chroma-hnswlib==0.7.3 not satisfied by version 0.7.5
       For full logs, run 'nix-store -l /nix/store/0svm9gd69lggnb56k1vwacgspc8vgw9p-python3.11-chromadb-0.5.3.drv'.
error: 1 dependencies of derivation '/nix/store/r7dxikz28vb08y6wh27fa03x6xb1rzg3-python3.11-langchain-chroma-0.2.9.drv' failed to build
-- Performing Test COMPILER_SUPPORTS_NO_AVX256_SPLIT - Success
-- Using ATen parallel backend: OMP
disabling CUDA because USE_CUDA is set false
CMake Deprecation Warning at third_party/sleef/CMakeLists.txt:87 (cmake_minimum_required):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.
```
