From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platomov-cpumicrocodes: init at 0-unstable-2025-05-12
Date: Mon, 02 Jun 2025 13:36:31 +0000
Message-ID: <413202.c2930769972@nixpkgs.nixlore.dev>
In-Reply-To: <413202@nixpkgs.nixlore.dev>
References: <413202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413202#issuecomment-2930769972
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AMD allegedly doesn't update microcode for their consumer level CPUs

Counterpoint. On a Ryzen 5600X:

```
[    0.885532] microcode: Current revision: 0x0a20102d
[    0.885534] microcode: Updated early from: 0x0a201016
```

Looking at https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/tree/amd-ucode/README I learn that this processor gets microcode from `microcode_amd_fam19h.bin`.

That file was [updated](https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/log/amd-ucode/microcode_amd_fam19h.bin) quite a bit over the last few years, but indeed mostly only for a very select list of CPUs.

The latest ucode bump ([2024-11-21](https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/commit/amd-ucode?id=48bb90cceb882cab8e9ab692bc5779d3bf3a13b8)) however added quite a few models, including the Ryzen 5600X as seen above.

So it is possible they've neglected shipping microcode updates for consumer CPUs in the past. But is that still true?

I find it difficult to retrieve microcode updates from arbitrary sources, because even though they might be signed we don't have any changelog or knowledge whether these updates are specific to an OEM platform.
