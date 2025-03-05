From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Wed, 05 Mar 2025 09:16:31 +0000
Message-ID: <386368.r2660419679@nixpkgs.nixlore.dev>
In-Reply-To: <386368@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#pullrequestreview-2660419679
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There's an issue I missed. Will test on x86_64 UEFI, UEFI w/CSM on real hardware and BIOS in a VM later today hopefully. Still needs testing on i686 and aarch64. The `useStorePaths` code path needs testing. We could potentially drop `useStorePaths`, I doubt any NixOS user is using FAT32 for the nix store, will likely never be used by anyone. Can the nix store even be placed in a filesystem without POSIX permissions? We can reintroduce it if upstream Limine supports other file systems at some point (unlikely, see [PHILOSOPHY.md](https://github.com/limine-bootloader/limine/blob/v9.x/PHILOSOPHY.md))
