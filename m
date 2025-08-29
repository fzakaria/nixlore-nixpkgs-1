From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Fri, 29 Aug 2025 10:38:39 +0000
Message-ID: <393287.rc2309822851@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2303147333@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2303147333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2309822851
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py

> There seem to be no nixos vm tests for xen yet, though?

If I may clarify: Xen is a hypervisor, and a very finicky one, at that. Any NixOS tests that boot Xen will simply cause the VM to hang because doing nested virtualisation of Xen under QEMU is extremely difficult under normal circumstances, and currently impossible given the specific QEMU configuration NixOS tests use.

This was extensively covered in past Xen PRs, and actually implementing Xen tests would require a significant amount of work in refactoring the whole NixOS test infrastructure. I really do not think it is viable for @digitalrane to implement these tests on their own at this time. Even upstream Xen is forgoing QEMU for full hypervisor integration tests and just running it bare-metal. QEMU is only used by upstream for minor smoke tests.
