From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken WiFi with current NixOS unstable on MacBook Air
Date: Mon, 06 Jul 2026 11:54:16 +0000
Message-ID: <423858.c4892467480@nixpkgs.nixlore.dev>
In-Reply-To: <423858@nixpkgs.nixlore.dev>
References: <423858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423858#issuecomment-4892467480
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hitting this on the **26.05 stable branch** after upgrading from 25.11 — so this now affects users doing a normal stable→stable upgrade, not just unstable.

**Hardware:** MacBook Air 6,2, `Broadcom BCM4360 [14e4:43a0]`
**Kernel:** 6.18.37 (26.05 default)
**Symptom:** kernel BUG during `wl` module load:
```
jump_label: Fatal kernel bug, unexpected op at osl_attach+0x1e/0x140 [wl] (e9 c8 00 00 00 != 0f 1f 44 00 00) size:5 type:1
kernel BUG at arch/x86/kernel/jump_label.c:73!
```
The `wl` module was compiled against a static-key layout that doesn't match the running kernel's — jump_label ABI mismatch, not IBT.

**Workaround confirmed on 26.05:** `boot.kernelPackages = pkgs.linuxPackages_6_12;` — same fix as the OP used on unstable. broadcom-sta loads cleanly.

For reference, `pkgs/os-specific/linux/broadcom-sta/default.nix` has patches for 6.12/6.13/6.14 but nothing for 6.15+; no 6.18-compat patch has landed yet.
