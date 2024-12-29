From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.qemu-user segfaults on startup on arm64
Date: Sun, 29 Dec 2024 07:04:35 +0000
Message-ID: <366902.c2564634544@nixpkgs.nixlore.dev>
In-Reply-To: <366902@nixpkgs.nixlore.dev>
References: <366902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366902#issuecomment-2564634544
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably related to `qemu-user`'s problem or emulating the clash between kernel's `vdso` and qemu-allocated `sbrk()` space: https://gitlab.com/qemu-project/qemu/-/issues/1913. Switching from `-static-pie` to `-static` makes the memory layout less dynamic.
