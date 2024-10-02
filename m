From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: allow building with ld.lld (for LTO)
Date: Wed, 02 Oct 2024 14:21:54 +0000
Message-ID: <344665.c2388779180@nixpkgs.nixlore.dev>
In-Reply-To: <344665@nixpkgs.nixlore.dev>
References: <344665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344665#issuecomment-2388779180
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, we shouldn't use the unwrapped toolchain because if something does need it but needs dynamic libraries then that would cause build failures. The safe and proper solution is to have LLVM lld and/or ld wrapper have the GNU ld behavior regarding the dynamic linker flag.
> 
> Can you point to the specific part of the wrapper that you think is the problem?

https://github.com/NixOS/nixpkgs/blob/2c549528478664ab79c0819660bda95ade102826/pkgs/build-support/bintools-wrapper/ld-wrapper.sh#L116-L192
