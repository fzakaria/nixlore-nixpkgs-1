From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: synthetic buildPlatform
Date: Sun, 22 Oct 2023 11:15:58 +0000
Message-ID: <262721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262721
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this totally crazy?

1. Pick some invalid [ELF `EI_OSABI` value](https://en.wikipedia.org/wiki/ELF_file_format#File_header) and proclaim it to belong to nixpkgs.
2. Have the pkgsBuildBuild `ld-wrapper` write that bogus `EI_OSABI` into all binaries it emits.
3. Use `binfmt_misc` to allow executing these invalidly-marked ELF objects *and (until the `preCheckPhase`) **only** these objects* from within the sandbox.  Technically you'd want something like `binfmt_misc` but done in userspace, not requiring kernel modules.  I think it's doable by monkeying with the linker.

This prevents you from executing hostPlatform binaries on the buildPlatform, even when build==host. It eliminates the epidemic of "works on native builds, breaks on cross-compiles".

Is this totally crazy?

Otherwise we're going to keep playing whack-a-mole because 95% of nixpkgs developers don't test on cross, and Hydra and OfBorg have almost no coverage for cross.  So we end up using humans as CI, which is not sustainable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262721
