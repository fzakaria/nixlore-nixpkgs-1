From: "physics-enthusiast" <physics-enthusiast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature Request: emulatedPkgs
Date: Mon, 18 Mar 2024 01:01:24 +0000
Message-ID: <296787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296787
X-GitHub-Login: physics-enthusiast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Followup to NixOS/nix#2561, now that [binfmt_misc namespaces](https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git/commit/?h=vfs.binfmt_misc&id=ecddcab2d1b15fea782889237093bd069979c8c7) have been merged into the 6.7 kernel. While painfully slow, emulation via `binfmt_misc` and QEMU is still significantly more reliable than hoping that `crossPkgs` happens to not be broken that day. It would hence be helpful from a stability perspective to be able to use foreign-architecture emulation on a per-derivation basis. This would be especially nice from a convenience perspective for cases where the binaries are intended to be run on the same NixOS system they are built on (for e.g. a declarative cross-arch VM or container), so that they can be added in a single rebuild (currently, an intermediate rebuild may sometimes be required to first enable global emulation of the relevant platform). Additionally, this could solve some of the reproducibility issues associated with the current global registration system by separating and isolating run-time emulation (`boot.binfmt.emulatedSystems`) from build-time emulation (`emulatedPkgs`) via the same `chroot` mechanism that the Nix builder already uses. The main difficulty aside from the implementation itself might be deciding what these derivations should do when the system doesn't support binfmt namespacing, since even within just the NixOS systems those with kernel >6.7 are still very much the minority.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/296787
