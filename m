From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platomov-cpumicrocodes: init at 0-unstable-2025-05-12
Date: Mon, 02 Jun 2025 12:20:23 +0000
Message-ID: <413202.c2930414019@nixpkgs.nixlore.dev>
In-Reply-To: <413202@nixpkgs.nixlore.dev>
References: <413202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413202#issuecomment-2930414019
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At some point I would like to implement [ucodenix](https://github.com/e-tho/ucodenix)in house, as well. But that's for another day.

Wouldn't it be worth to try fixing `hardware.cpu.amd.updateMicrocode` instead?

My take here for this derivation is: find out the procedure @platomav uses to extract these files, and reproduce it here with Nix instead, fetching the files directly from Microsoft/AMD/BIOS manufacturers. Make it safe!

> Why did you 👎 the PR ?

I clearly disagree with running code from a random repo in a security ring deeper than the kernel itself. Microcode was used as a backdoor by researchers before.

This was brought up before and rejected by others as well: https://discourse.nixos.org/t/amd-microcode-updates-not-applying/31923/20

---

Anyway, I don't have the authority to reject this, but should be something for `@NixOS/security` (skipped tagging deliberately) to maybe have a look.
