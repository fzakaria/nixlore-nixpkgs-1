From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cpp: add ROCm and Vulkan support, rename from openai-whisper-cpp
Date: Mon, 16 Dec 2024 23:07:39 +0000
Message-ID: <365033.rc1887690809@nixpkgs.nixlore.dev>
In-Reply-To: <365033.rc1885876300@nixpkgs.nixlore.dev>
References: <365033@nixpkgs.nixlore.dev> <365033.rc1885876300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365033#discussion_r1887690809
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
> @@ -0,0 +1,185 @@
> [...]
> +    ++ optionals rocmSupport [
> +      (cmakeFeature "CMAKE_C_COMPILER" "hipcc")
> +      (cmakeFeature "CMAKE_CXX_COMPILER" "hipcc")
> +
> +      # Build all targets supported by rocBLAS. When updating search for TARGET_LIST_ROCM
> +      # in https://github.com/ROCmSoftwarePlatform/rocBLAS/blob/develop/CMakeLists.txt
> +      # and select the line that matches the current nixpkgs version of rocBLAS.
> +      "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" rocmPackages.clr.gpuTargets}"

Done
