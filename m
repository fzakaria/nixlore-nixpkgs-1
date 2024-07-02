From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elan: does not keep interpreter alive through nix gc
Date: Tue, 02 Jul 2024 07:03:43 +0000
Message-ID: <323961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323961
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current `elan` package has a patch at
[0001-dynamically-patchelf-binaries.patch](https://github.com/NixOS/nixpkgs/blob/0f56e3221392452f2c38e3ddf2eba03abda6bf47/pkgs/applications/science/logic/elan/0001-dynamically-patchelf-binaries.patch) that `patchelf`s the downloaded binary with the current interpreter. This is great, and works well, it seems.

One wrinkle is that (unless I am missing something) nothing prevents `nix gc` from freeing that interpreter, e.g. after a system update, and thus breaking the patched `lean` binary.

Is there a reasonably simple way to prevent that?

It would suffice to run
```
nix-store --realize --add-root ~/.elan/toolchains/$TOOLCHAIN/elf-interpreter "@dynamicLinker@
```
to create a symlink into the nix store that itself is linked from `/nix/var/nix/gcroots/auto` to keep it alive exactly as long as that directory in `~/.elan/toolchains/` exists, would it?

Pinging @kha and @gebner as people who have touched that patch before.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323961
