From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: disable hardening option "relro" on aarch64
Date: Sat, 12 Jul 2025 21:25:04 +0000
Message-ID: <424233.c3066056333@nixpkgs.nixlore.dev>
In-Reply-To: <424233@nixpkgs.nixlore.dev>
References: <424233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424233#issuecomment-3066056333
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently aarch64-unknown-none-ld (aka aarch64-elf) does not support relro, when I last tried it 3-4 months ago there was no such issue IIRC. I can gate it for aarch64 (I probably should have).

Reproducible with `nix-build . -A OVMF --arg crossSystem '"aarch64-elf"'`. Does not affect aarch64-linux. I could build for aarch64-linux but when in a project where my host is x86_64-linux and my target is freestanding aarch64 it is ugly to build for aarch64-linux, especially when there's no such issue for other architectures (I've tested x86_64-elf and riscv64-elf, I'll try loongarch64-elf soon)
