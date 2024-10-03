From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.linux
Date: Thu, 03 Oct 2024 12:15:36 +0000
Message-ID: <321667.c2391270638@nixpkgs.nixlore.dev>
In-Reply-To: <321667@nixpkgs.nixlore.dev>
References: <321667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321667#issuecomment-2391270638
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One possible option to fix this is also to add some `-static` to relevant places in the Linux kernel. The way the ld wrapper the dynamic linking magic is turned off when there is an explicit `-static` on the command line.

E.g. here: https://github.com/torvalds/linux/blob/master/arch/x86/boot/Makefile#L91

Other architectures in the Linux kernel actually do that. :thinking:
