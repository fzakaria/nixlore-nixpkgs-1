From: "workingjubilee" <workingjubilee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rust 1.77 will clash harder with GNU binutils on Darwin Nix
Date: Wed, 27 Mar 2024 22:59:15 +0000
Message-ID: <299606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299606
X-GitHub-Login: workingjubilee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

cargo 1.77 started stripping debuginfo by default for `cargo build --release` in order to [make Rust binaries smaller by default](https://kobzol.github.io/rust/cargo/2024/01/23/making-rust-binaries-smaller-by-default.html), but on macOS, if somehow the "wrong" (GNU binutils ~2.41, I believe?) `strip` gets into the PATH, the `strip` call will result in a segfaulting binary when executed. [nixpkgs does try to work around this already](https://github.com/NixOS/nixpkgs/blob/b07adff97cbe1f994715b987385ea94b20edbf22/pkgs/os-specific/darwin/binutils/default.nix#L16-L38), and things work fine when the "right" `strip` is the path.

based on bug reports from macOS users, this is often not enough for many actually-extant user configurations. macOS users that use Nix are running into this anyways, due to their PATH rearranging (possibly after entering a nix shell? flake? no idea...). it is possible some specific Nix-based tooling is causing the problem, as a result, and not nixpkgs per se, but we have not gotten enough information from reports to narrow this down... it's simultaneously pervasive and elusive, despite the known reasons.

I decided to file this bug, even though it is incredibly vague, because you may wish to figure out a position on this issue before you land [an upgrade to the Rust 1.77 toolchain for nixpkgs](https://github.com/NixOS/nixpkgs/pull/298340), and because people seem to prefer opening the issue against rust-lang as it regresses on the latest version of the toolchain, despite being a preexisting issue (i.e. the "wrong strip" could already be a problem if someone enabled it in their Cargo.toml's build settings, or used it "by hand"). please feel free to close it whenever.

### Steps To Reproduce
steps to reproduce the behavior:
1. put the GNU strip first in the PATH while on macOS
2. set up the rust 1.77 toolchain
3. `cargo run --release`

technically this also happens with compiling a C program and stripping it "manually", etc.

### Expected behavior
printing "Hello world!", probably.

### Screenshots
nah.

### Additional context
apparently homebrew also sometimes causes this problem.

### Notify maintainers
idk who should be bothered over this.

### Metadata
not applicable.

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299606
