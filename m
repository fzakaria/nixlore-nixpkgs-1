From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: limine
Date: Wed, 29 Jan 2025 06:31:30 +0000
Message-ID: <377469.c2620820735@nixpkgs.nixlore.dev>
In-Reply-To: <377469@nixpkgs.nixlore.dev>
References: <377469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377469#issuecomment-2620820735
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The culprit is this line at the top of `toolchain-files/uefi-x86_64-toolchain.mk`: `Warning: supplying the --target argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.`

It seems Limine tried to add a `--target` flag to indicate a freestanding UEFI target and Nix tried to print a warning about this, which Limine redirected into that make file. We'd probably need some way to compile the host tool with a wrapped toolchain, and the bootloader itself with an unwrapped toolchain. The alternative would be to ignore it and strip the line in question from the toolchain file after configuration.

Edit: Adding `postConfigure = "grep -l 'Warning: ' toolchain-files/* | xargs sed -i '1d'";` makes it build, though I don't know whether or not it would actually work. A better solution would probably be to pass `CC_FOR_TARGET`, etc, to configure.
