From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ruby-3.3.8 cross (x86_64-linux -> aarch64-linux)
Date: Wed, 25 Nov 2026 14:36:26 +0000
Message-ID: <405767.c7165537940@nixpkgs.nixlore.dev>
In-Reply-To: <405767@nixpkgs.nixlore.dev>
References: <405767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405767#issuecomment-7165537940
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by #461684 (c286dcb01729, merged 2025-11-18), which passes `--target` to rustc via `NIX_RUSTFLAGS` when cross-compiling with YJIT. Verified `pkgsCross.aarch64-multiplatform.ruby` (3.4.13) builds from x86_64-linux on current master, and the result runs under qemu-aarch64 with YJIT enabled:
```
ruby 3.4.13 (2026-11-19 revision 48857d6f2e) +YJIT +PRISM [aarch64-linux]
```
Closing, feel free to reopen if you still hit this.
