From: "rodfersou" <rodfersou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cpp: add ROCm and Vulkan support, rename from openai-whisper-cpp
Date: Sun, 22 Dec 2024 08:06:57 +0000
Message-ID: <365033.rc1894832943@nixpkgs.nixlore.dev>
In-Reply-To: <365033.rc1894832207@nixpkgs.nixlore.dev>
References: <365033@nixpkgs.nixlore.dev> <365033.rc1894832207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365033#discussion_r1894832943
X-GitHub-Login: rodfersou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
> @@ -0,0 +1,192 @@
> [...]
> +      # Build all targets supported by rocBLAS. When updating search for TARGET_LIST_ROCM
> +      # in https://github.com/ROCmSoftwarePlatform/rocBLAS/blob/develop/CMakeLists.txt
> +      # and select the line that matches the current nixpkgs version of rocBLAS.
> +      "-DAMDGPU_TARGETS=${rocmGpuTargets}"
> +    ]
> +    ++ optionals metalSupport [
> +      (cmakeFeature "CMAKE_C_FLAGS" "-D__ARM_FEATURE_DOTPROD=1")
> +      (cmakeBool "LLAMA_METAL_EMBED_LIBRARY" true)

the original code also had few more flags:

```nix
  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
    WHISPER_COREML = "1";
    WHISPER_COREML_ALLOW_FALLBACK = "1";
    WHISPER_METAL_EMBED_LIBRARY = "1";
  }
```
