From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.5.4 -> 0.5.5
Date: Thu, 16 Jan 2025 14:54:25 +0000
Message-ID: <373234.rc1918704217@nixpkgs.nixlore.dev>
In-Reply-To: <373234.patch.8b67d6d77a43@nixpkgs.nixlore.dev>
References: <373234@nixpkgs.nixlore.dev> <373234.patch.8b67d6d77a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373234#discussion_r1918704217
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -68,6 +68,8 @@ let
>    enableRocm = rocmRequested && stdenv.hostPlatform.isLinux;
>    enableCuda = cudaRequested && stdenv.hostPlatform.isLinux;
>  
> +  enableGPU = (enableRocm || enableCuda) && stdenv.hostPlatform.isLinux;

Both `enableRocm` and `enableCuda` already require `stdenv.hostPlatform.isLinux`, so it's an unnecessary no-op here and should be removed to reduce noise.

``` suggestion
  enableGPU = enableRocm || enableCuda;
```

However, I personally don't think that this (replacing `(enableRocm || enableCuda)` with `enableGPU`) is a particularly good idea, and should probably be reverted:
- It doesn't seem to have any benefits.
  - In my opinion, I don't think it improves readability or clarity (though that's subjective).
  - Deduplication isn't an inherent good: it's good for patterns that are complex or patterns that are repeated often, but I don't think it's beneficial in this case of a trivial pattern repeated only a few times.
- It causes unnecessary lock-in/ossification/calcification, reducing ease of future flexibility. In other words, it may not be "future-proof".
  - If a Vulkan or oneAPI backend is added, some uses of `(enableRocm || enableCuda)` may require one or both of Vulkan or oneAPI to be added, but some may not and may only work with (or be required by) ROCm and CUDA, so this change may need to be reverted anyway to allow the divergence.

I admit that it doesn't matter much either way, but in my opinion this change is unnecessary and potentially slightly detrimental.
