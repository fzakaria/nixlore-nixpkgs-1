From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.firefox-unwrapped
Date: Thu, 27 Feb 2025 06:17:00 +0000
Message-ID: <385466.c2687015139@nixpkgs.nixlore.dev>
In-Reply-To: <385466@nixpkgs.nixlore.dev>
References: <385466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385466#issuecomment-2687015139
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm well aware, the thing is LLVM in `pkgsLLVM` isn't the same. All dependencies of Firefox are built with LLVM, libgcc stuff is replaced with libunwind and compiler-rt. `libstdc++` is replaced with `libc++`. The bintools are different. Even if Firefox is built with LLVM currently, it's not the same.

The first error suggests Firefox is trying to link with libstdc++ which isn't the C++ stdlib with LLVM. The fix is to get Firefox to switch over to libc++ when building with `pkgsLLVM`. The 2nd error looks to be a continued part of the first error. The 3rd error looks to be something with Firefox's C++ code and LLVM's libc++ which aren't mixing right.
