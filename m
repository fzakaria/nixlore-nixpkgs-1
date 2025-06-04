From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/qemu-vm: allow passing diskSize...
Date: Wed, 04 Jun 2025 07:22:45 +0000
Message-ID: <349624.r2895588468@nixpkgs.nixlore.dev>
In-Reply-To: <349624@nixpkgs.nixlore.dev>
References: <349624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349624#pullrequestreview-2895588468
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS tests are hanging forever.

Tried to run `nixosTests.limine.bios`, `nixosTests.limine.uefi`.

Everything hangs around here:
```
vm-test-run-uefi> machine # [   21.702230] RAX: ffffffffffffffda RBX: 000000004033b2a0 RCX: 00007f9550715fed
vm-test-run-uefi> machine # [   21.702995] RDX: 00000000000000e7 RSI: ffffffffffffff88 RDI: 0000000000000001
vm-test-run-uefi> machine # [   21.703769] RBP: 0000000000000004 R08: 00007ffe3527e5f0 R09: 0000000000000004
vm-test-run-uefi> machine # [   21.704562] R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000004
vm-test-run-uefi> machine # [   21.705349] R13: 00007ffe3527e9d0 R14: 0000000000000000 R15: 00000000004fc168
vm-test-run-uefi> machine # [   21.706116]  </TASK>
vm-test-run-uefi> machine # [   21.706436] Kernel Offset: 0x2f600000 from 0xffffffff81000000 (relocation range: 0xffffffff80000000-0xffffffffbfffffff)
vm-test-run-uefi> machine # [   21.717721] Rebooting in 1 seconds..
vm-test-run-bios> machine # [    0.898080] RBP: 0000000000000004 R08: 00007ffc6293c900 R09: 00004
vm-test-run-bios> machine # [    0.898565] R10: 0000000000000000 R11: 0000000000000246 R12: 00004
vm-test-run-bios> machine # [    0.899040] R13: 00007ffc6293cce0 R14: 0000000000000000 R15: 00008
vm-test-run-bios> machine # [    0.899531]  </TASK>
vm-test-run-bios> machine # [    0.899725] Kernel Offset: 0x1ce00000 from 0xffffffff81000000 (re)
vm-test-run-bios> machine # [    0.906818] Rebooting in 1 seconds..
```
