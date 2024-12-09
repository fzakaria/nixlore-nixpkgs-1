From: "illuhad" <illuhad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Mon, 09 Dec 2024 00:59:29 +0000
Message-ID: <360893.c2526568604@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2526568604
X-GitHub-Login: illuhad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yboettcher thanks for the details. I assumed that since

> Setting the mentioned variables however, only added some initial output about a few AMD_COMGR_ACTION_... calls that all ended with AMD_COMGR_STATUS_SUCCESS, so I guess that's not helpful.

there was an issue retrieving the logs. Anyway, from you `ACPP_DEBUG_LEVEL=3` I noticed that there is no sign of it linking any bitcode libraries into the kernel. You would expect to see something like

`LLVMToAmdgpu: Linking with bitcode file: ....`

for each of the relevant ROCm bitcode libraries like `ockl.bc`, `ocml.bc`, `oclc_*.bc` etc.
Probably - for some reason - those bitcode libraries don't get linked, which then results in any function calls that AdaptiveCpp does into these bitcode libraries to remain unresolved. The result is then a JIT failure.

From you IR output, we can see that it tries to call `__ockl_get_group_id()` and `__ockl_get_local_id()` from ROCm `ockl.bc`, so it clearly needs these libraries for this kernel. Apart from that, I'm not seeing anything interesting or surprising in the IR - it looks fine.

The way the AdaptiveCpp amdgpu backend discovers these bitcode libraries is at the moment a bit hacky (for various reasons): It tries to invoke `hipcc` to figure out which bitcode libraries `hipcc` links, and then pull in the same ones. My guess is that something goes wrong there.
If  you want to debug this, this is where I'd look and put in a couple of printf statements: https://github.com/AdaptiveCpp/AdaptiveCpp/blob/2d47fb0d533db54dbba3bf803f3997ac95929241/src/compiler/llvm-to-backend/amdgpu/LLVMToAmdgpu.cpp#L126


> I noticed that when I run a binary that was compiled with generic with the ACPP_DEBUG_LEVEL=3 variable set, it tells me about the various backends AdaptiveCpp discovers. Does rocm show up for you there?

You can also try `acpp-info -l`, which prints the same information but avoids you having to sift through pages of debug output ;)
But yes, I agree that when it runs unexpectedly on the host it's much more likely to be an issue with the runtime not seeing the backend/device rather than a compiler issue.
