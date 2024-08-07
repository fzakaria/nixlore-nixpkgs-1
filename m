From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Wed, 07 Aug 2024 21:15:34 +0000
Message-ID: <308097.c2274360929@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2274360929
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At this point, I am able to stream to the headset, albeit only using software encoding. NVENC crashes with the following:
> 
> ```
> 21:47:49.921119925 ERROR Encoder: cu->cuMemcpy2DAsync(&cpy, cuda_dev->stream) failed
> 21:47:49.921504605 ERROR Encoder:  -> CUDA_ERROR_INVALID_VALUE: invalid argument
> 21:47:49.921578803 ERROR Encoder: 
> 21:47:50.198207015 ERROR error in encoder thread: Failed to transfer Vulkan image to CUDA frame Generic error in an external library
> ```


About this, cudatoolkit might be needed for that to work. Maybe adding it as a dependency (if cudaSupport is enabled) could fix this?  
Wivrn [needs it](https://github.com/NixOS/nixpkgs/pull/316975/files#diff-0b0f2e2eaf79f3668b729c443bdee7d508318ed400fe5659c324434bca9fccb5R120), so this might be the case on ALVR too
