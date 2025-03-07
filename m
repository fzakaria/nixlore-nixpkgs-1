From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_20.libc-full: fix building
Date: Fri, 07 Mar 2025 14:47:14 +0000
Message-ID: <385706.c2706633731@nixpkgs.nixlore.dev>
In-Reply-To: <385706@nixpkgs.nixlore.dev>
References: <385706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385706#issuecomment-2706633731
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM libc doesn't control that behavior, it comes from CMake itself. I believe we have to enable the same flags to force CMake to not check if the compilers work in compiler-rt if there's no libc. I don't think there's any way to get around this.
