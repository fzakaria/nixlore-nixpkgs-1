From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: limine
Date: Thu, 12 Sep 2024 00:32:02 +0000
Message-ID: <304746.c2345025774@nixpkgs.nixlore.dev>
In-Reply-To: <304746@nixpkgs.nixlore.dev>
References: <304746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304746#issuecomment-2345025774
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs package broke when upstream added RISC-V support here https://github.com/limine-bootloader/limine/commit/9274ee656e3bbd147a2ee44d4ff8a2f37359f2c9

Because LLVM doesn't support zerocallusedregs hardening on RISC-V, it was silently failing here: https://github.com/osdev0/freestanding-toolchain/blob/trunk/freestanding-toolchain#L65
