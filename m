From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.libc: init at 20.0.0-unstable-2024-12-08
Date: Thu, 19 Dec 2024 05:47:41 +0000
Message-ID: <363449.c2552839827@nixpkgs.nixlore.dev>
In-Reply-To: <363449@nixpkgs.nixlore.dev>
References: <363449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363449#issuecomment-2552839827
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out why LLVM libc doesn't build in full mode, it's because GCC doesn't support `gnu::naked` on aarch64. Using `pkgsLLVM` or `clangStdenv` is working after I adjust the CC wrapper to remove `-lunwind`.
