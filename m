From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook, rustc: Force frame pointers for !isx86_32
Date: Sat, 28 Jun 2025 21:32:15 +0000
Message-ID: <420797.c3016058607@nixpkgs.nixlore.dev>
In-Reply-To: <420797@nixpkgs.nixlore.dev>
References: <420797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420797#issuecomment-3016058607
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll give it a shot on `x86_64-linux`.

Edit: at least in `result/lib/librustc_driver-717ca1e5292acbec.so` I get a bunch of `push %rbp` and `pop %rbp` in the disassembly? I can indeed not find them inside of `$out/bin/rustc`, but that binary does nothing but load its driver.

As much as github allows me to upload of the disassembly (25M gzipped, the first 1/6 of the .text section) so you can inspect it yourself: [librustc_driver-717ca1e5292acbec.so.disasm-1.gz](https://github.com/user-attachments/files/20964884/librustc_driver-717ca1e5292acbec.so.disasm-1.gz)
