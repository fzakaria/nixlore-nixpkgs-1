From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {linux,kmod}: patches for buidling with `CONFIG_MODULES` disabled
Date: Wed, 02 Dec 2026 17:10:58 +0000
Message-ID: <587564.c7353017225@nixpkgs.nixlore.dev>
In-Reply-To: <587564@nixpkgs.nixlore.dev>
References: <587564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587564#issuecomment-7353017225
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202171058.evk71f4FwgJAVvh9fodSkcy4u96_DnKVr36HB-Ywzj0@z>

Updated the PR description to reflect that I did some testing. I wrote an ad-hoc script to build the `nixos-` channel blockers and chained it with `nixpkgs-review`. Logs for the build after the latest force-push are attached to this reply.

The `nixos.tests` NixOS VM test derivations successfully built, so yes, the kernel is _not broken_. :D

```
$ grep ".drv' failed to build" pr-587564.channel-blockers.*.log
pr-587564.channel-blockers.aarch64-linux.log:WARNING:root:The derivation '/nix/store/hwbwc9siblnw0zn42l2557z1x89k6zjz-nixpkgs-tarball-27.05pre56789.gfedcba.drv' failed to build
pr-587564.channel-blockers.aarch64-linux.log:WARNING:root:The derivation '/nix/store/bv5kmqvrf7dj2d97lrymdsna3h28f3qw-nixpkgs-release-checks.drv' failed to build
pr-587564.channel-blockers.x86_64-linux.log:WARNING:root:The derivation '/nix/store/qlxns0nli3201s9c423vgf10v2l8nzkf-dummy.drv' failed to build
pr-587564.channel-blockers.x86_64-linux.log:WARNING:root:The derivation '/nix/store/qc7skyx7jcc4fnbahzv5za5dp0135bdz-nixpkgs-release-checks.drv' failed to build
```

The ad-hoc script is: https://codeberg.org/thefossguy/dotfiles/src/commit/f987d701392e9eda7c83a39c54152e846f94bafa/.local/scripts/maintainer/nixos/build-nixos-channel-blockers.py

Compressed logs: 
[pr-587564-logs.tgz](https://github.com/user-attachments/files/35755155/pr-587564-logs.tgz)

---

The PR, IMHO, is now thoroughly tested. :)
