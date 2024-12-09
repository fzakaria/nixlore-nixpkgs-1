From: "yboettcher" <yboettcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Mon, 09 Dec 2024 00:36:18 +0000
Message-ID: <360893.c2526551266@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2526551266
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@illuhad, thank you very much for your insights!
I guess it works fine with other backends. I compiled a simple test file with `generic` and at runtime told AdaptiveCpp to use the omp backend using the `ACPP_VISIBILITY_MASK` variable, which ran fine (just to double check, I also used the variable to enforce the hip backend which lead to the error I encountered earlier).

Given that we get the `jit::compile: Encountered errors:` line, which looks like it originates from [here](https://github.com/AdaptiveCpp/AdaptiveCpp/blob/fc51dae9006d6858fc9c33148cc5f935bb56b075/include/hipSYCL/glue/llvm-sscp/jit.hpp#L297), I would assume that both rocm and AdaptiveCpp know that compilation failed.

`ACPP_DEBUG_LEVEL=3` does give me quite a lot of logging, but (at least to me) it did not contain anything suspicious.

Given that `generic` appears to be the most important target for AdaptiveCpp, I would like to make this work, if it is possible from within this build script. However, given that the call to hiprtc appears to fail, it might also be "something" with nixos rocm packaging, which I guess is out of scope here.

I added some more details (including the dumped IR) [here](https://gist.github.com/yboettcher/1df0d4ae3343f496847443654e753d28).

@blenderfreaky
Interesting find with the wrapping. I also just removed all wrapping and it did "just work". Well, it still didn't run for `generic` on hip, but it apparently also did not break anything else. Aside from compiling with `--acpp_targets="hip"` which now complains about being unable to find the rocm device library. But that can be dealt with by the user by supplying a suitable path.

I noticed that when I run a binary that was compiled with `generic` with the `ACPP_DEBUG_LEVEL=3` variable set, it tells me about the various backends AdaptiveCpp discovers. Does rocm show up for you there?

Log excerpt when executing
```
[AdaptiveCpp Info] backend_loader: Searching path for backend libs: '"/nix/store/8373mglfq1n3zz4pf61qd3350zvx3mpq-adaptivecpp-24.06.0/bin/../lib/hipSYCL"'
[AdaptiveCpp Info] backend_loader: Successfully opened plugin: "/nix/store/8373mglfq1n3zz4pf61qd3350zvx3mpq-adaptivecpp-24.06.0/bin/../lib/hipSYCL/librt-backend-hip.so" for backend 'hip'
[AdaptiveCpp Info] backend_loader: Successfully opened plugin: "/nix/store/8373mglfq1n3zz4pf61qd3350zvx3mpq-adaptivecpp-24.06.0/bin/../lib/hipSYCL/librt-backend-omp.so" for backend 'omp'
[AdaptiveCpp Info] Registering backend: 'hip'...
[AdaptiveCpp Info] Registering backend: 'omp'...
[AdaptiveCpp Info] Discovered devices from backend 'HIP': 
[AdaptiveCpp Info]   device 0: 
[AdaptiveCpp Info]     vendor: AMD
[AdaptiveCpp Info]     name: AMD Radeon RX 7800 XT
[AdaptiveCpp Info] Discovered devices from backend 'OpenMP': 
[AdaptiveCpp Info]   device 0: 
[AdaptiveCpp Info]     vendor: the hipSYCL project
[AdaptiveCpp Info]     name: hipSYCL OpenMP host device
```
