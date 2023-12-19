From: "zzywysm" <zzywysm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux kernel builds with relro hardening that gets ignored
Date: Tue, 19 Dec 2023 14:45:38 +0000
Message-ID: <275424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275424
X-GitHub-Login: zzywysm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the Linux kernel gets built, it uses the standard set of Nix hardening flags.  However, the kernel is incompatible with the "relro" option, leading to a ton of warnings being logged and the option getting ignored.

### Steps To Reproduce
1. Look at pretty much any kernel build log, e.g. https://hydra.nixos.org/build/244324936
2. Observe many many instances of the following warning:
/nix/store/zzxh4c6lg7f04sav05h4hca94d4hch1m-binutils-2.40/bin/ld: warning: -z relro ignored

### Additional context
This can almost certainly be fixed with the proper application of the line
hardeningDisable = [ "relro" ];

If I knew the proper place to put it, I'd have filed a pull request instead.

### Notify maintainers
cc @Artturin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275424
