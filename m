From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.composable_kernel: compress output
Date: Wed, 03 Apr 2024 10:29:04 +0000
Message-ID: <299589.c2034188739@nixpkgs.nixlore.dev>
In-Reply-To: <299589@nixpkgs.nixlore.dev>
References: <299589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299589#issuecomment-2034188739
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An option would be to cherry-pick [llvm/llvm-project@7e28234](https://github.com/llvm/llvm-project/commit/7e2823438e920d25364ff92b62ad90020c31bb59) to ROCm's LLVM.

Thanks for linking this, I was aware of the `-compress` option for `clang-offload-bundler` and that it is not present yet in version of LLVM we use in ROCm, but I was not aware of the associated back and forth. I might find the time to see if this works out of the box, but currently I cannot invest a lot of time into getting it to work.

> An option would be to cherry-pick [llvm/llvm-project@7e28234](https://github.com/llvm/llvm-project/commit/7e2823438e920d25364ff92b62ad90020c31bb59) to ROCm's LLVM.
> 
> Or maybe backport [ROCm/composable_kernel#1044](https://github.com/ROCm/composable_kernel/pull/1044) and [ROCm/MIOpen#2526](https://github.com/ROCm/MIOpen/pull/2526). I've tried this a few months ago ([GZGavinZhao/composable_kernel@c8d9ac8](https://github.com/GZGavinZhao/composable_kernel/commit/c8d9ac8eb68f710a41dc9151cd5e463febd49833)) and I don't recall getting too much space improvement, but I could've mis-remembered since my original intention wasn't to save space.

To me it looks like this just splits up that huge file in a few smaller ones that add up to roughly the same total size again, so it does not help us with the self-imposed limit we have here. Going by that first PR it also looks like it would need corresponding changes in other places. I cannot invest the time required to try this.
