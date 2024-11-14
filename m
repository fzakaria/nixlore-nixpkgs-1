From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.llvm: Drop dependency on target through libbfd
Date: Thu, 14 Nov 2024 11:05:39 +0000
Message-ID: <355532.c2476054093@nixpkgs.nixlore.dev>
In-Reply-To: <355532@nixpkgs.nixlore.dev>
References: <355532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355532#issuecomment-2476054093
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if the header has any target specific CPP? If not, we could actually build `LLVMgold.so` unconditonally. Currently we have some silly non-sharing of LLVM depending on whether platforms are supported by bfd or not. Another worthwhile investigation could be to figure out if we could split out the plugin from the LLVM derivation altogether which would arguably be the cleanest solution.
