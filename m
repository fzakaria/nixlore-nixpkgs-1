From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libvpx (when cross-compiling for RISCV)
Date: Wed, 10 Jul 2024 14:41:31 +0000
Message-ID: <326129.c2220702984@nixpkgs.nixlore.dev>
In-Reply-To: <326129@nixpkgs.nixlore.dev>
References: <326129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326129#issuecomment-2220702984
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify what happened, libvpx never worked with cross compiling. Before the PR which fixed it, we were forcing it the target config which would make it bypass that toolchain check. However that caused issues with aarch64. Right now, libvpx doesn't explicitly support RISC-V so the fix that was just merged told libvpx to use the generic Linux target.
