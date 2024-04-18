From: "mahmoud-moursy" <mahmoud-moursy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: limine
Date: Thu, 18 Apr 2024 01:27:39 +0000
Message-ID: <304746.c2062830118@nixpkgs.nixlore.dev>
In-Reply-To: <304746@nixpkgs.nixlore.dev>
References: <304746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304746#issuecomment-2062830118
X-GitHub-Login: mahmoud-moursy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd personally disagree and argue that we should try to keep nix packages as similar as possible across all platforms to keep with consumer expectation of replicability, so keeping `--enable-all` is probably a good call. I think we might need to change the `nativeBuildInputs` for `darwin-aarch64` systems to fix this.

[Here is a useful article section I found on the OSDev wiki](https://wiki.osdev.org/Limine_Bare_Bones#Compiling_the_kernel_on_macOS), as it points out probably the exact problem we're having.

> The macOS Xcode toolchain uses Mach-O binaries, and not the ELF binaries required for this Limine-compliant kernel. A solution is to build a [GCC Cross-Compiler](https://wiki.osdev.org/GCC_Cross-Compiler), or to obtain one from [homebrew](https://brew.sh/) by installing the x86_64-elf-gcc package. After one of these is done, build using make CC=x86_64-elf-gcc LD=x86_64-elf-ld.

I think this is why I'm getting all the incorrect argument errors -- by default, the *wrong* linker is being used because Apple just loves replacing the standard solution with their own home-grown garbage. 🙃
