From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.libc: fix infinite recursion
Date: Fri, 04 Apr 2025 17:54:05 +0000
Message-ID: <375330.c2779415471@nixpkgs.nixlore.dev>
In-Reply-To: <375330@nixpkgs.nixlore.dev>
References: <375330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375330#issuecomment-2779415471
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the stack trace? That PR worked around it so `pkgsLLVM.pkgsLLVMLibc.stdenv` evals. I think I have an idea why `pkgsLLVMLibc.stdenv` itself is failing and it's the same reason why I had to add `isClang = true`. It's a kinda hacky workaround that #365057 would provide a pathway to a proper fix.
