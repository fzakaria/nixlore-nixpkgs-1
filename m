From: "GZGavinZhao" <GZGavinZhao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Sun, 31 Mar 2024 01:17:37 +0000
Message-ID: <298388.c2028518486@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2028518486
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mschwaig Thank you for your review! I'll respond to the review comments either tomorrow or Monday. I'll respond to your questions at the end of your comment first since I'm asking another person to join this conversation.

> 1. Do you want to upstream this?
> 2. Is something like this is likely to land upstream?

I'll answer these two questions together: No to both. To my knowledge, AMD has already presented and upstreamed (to LLVM) [Generic Targets](https://github.com/llvm/llvm-project/pull/76955) as the once-and-for-all and robust solution to GPU compatibility issues. Therefore, they will not be accepting workaround patches like the ones presented in this PR.

Hi @cgmb. Sorry to ping you. If you could verify the info above, that would be appreciated. Thank you!

> 3. Who else is carrying or planning to carry these patches? Solus?

Solus definitely yes, as long as I'm the ROCm maintainer for Solus. Probably Debian as well depending on @cgmb. Ideally I would like to convince Arch and Fedora to also get on to the same boat. :smiling_imp: 

> 4. Do these changes cover all of ROCm?

To the best of my knowledge, yes. The changes in `clr` and `rocm-runtime` is enough to cover 90% of the use cases, because it directly targets the HIP runtime. The only cases where we still need to patch manually (rocBLAS, Tensile, and MIOpen) is caused by these libraries querying the GPU arch **on their own** to choose what GPU code to execute, instead of relying on the HIP runtime to decide.

`llama.cpp`, stable diffusion, and any application/library that relies on ROCm that I have run, can run with these set of patches without issues. My hardware is `gfx1032` (masked as `gfx1030`) and `gfx90c` (masked as `gfx900`).

> 5. Is `composable_kernel` affected by these changes (since that project also seems to build a lot of things per ISA)? How?

No, `composable_kernel` doesn't need additional changes to get the same compatibility improvement. As explained in the response in 4., the changes in the HIP runtime covers most cases, which includes `composable_kernel`. I have read through the codebase of `composable_kernel` and concluded that `composable_kernel` relies solely on the HIP runtime to decide what GPU code to execute, so patches to the HIP runtime is enough. I have verified this by passing the `composable_kernel` test suite on my GPU with this set of patches.
