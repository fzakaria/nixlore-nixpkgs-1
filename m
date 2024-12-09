From: "illuhad" <illuhad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Mon, 09 Dec 2024 05:12:16 +0000
Message-ID: <360893.c2526908576@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2526908576
X-GitHub-Login: illuhad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think hipcc is broken per-se, it's just that NixOS seperates the device libs and hipcc into two separate packages.

What is the workflow for users? Can they just invoke `hipcc` if both packages are installed without having to pass extra flags to configure it?
If yes, then it should work with AdaptiveCpp. If no, then probably every Makefile using `hipcc` will be broken too.

As I said, the fallback path is not well-tested. It would be more predictable to get it to work with `hipcc`, where we deliberately do not pass in such flags:
https://github.com/AdaptiveCpp/AdaptiveCpp/blob/2d47fb0d533db54dbba3bf803f3997ac95929241/src/compiler/llvm-to-backend/amdgpu/LLVMToAmdgpu.cpp#L162

The fallback path seems to assume a standard ROCm directory layout where the bitcode libraries live in `$ROCM_PATH/amdgcn/bitcode`:
https://github.com/AdaptiveCpp/AdaptiveCpp/blob/2d47fb0d533db54dbba3bf803f3997ac95929241/src/compiler/llvm-to-backend/amdgpu/LLVMToAmdgpu.cpp#L214C54-L214C62
So there is no way to configure this in the JIT compiler. As I said, the assumption is that `hipcc` is already correctly configured and works out of the box.
