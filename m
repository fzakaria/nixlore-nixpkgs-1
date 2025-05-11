From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-psp: init at 0.2.8
Date: Sun, 11 May 2025 10:43:16 +0000
Message-ID: <406129.r2831338393@nixpkgs.nixlore.dev>
In-Reply-To: <406129@nixpkgs.nixlore.dev>
References: <406129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406129#pullrequestreview-2831338393
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

DRV LGTM. Maybe `homepage` could have `/tree/master/cargo-psp` appended. Was able to test with:
```ShellSession
$ git clone https://github.com/overdrivenpotato/rust-psp
$ cd rust-psp/examples/hello-world
$ nix shell github:nix-community/fenix/monthly#complete.toolchain --override-input nixpkgs nixpkgs
$ PATH=~/.cache/nixpkgs-review/pr-406129/results/cargo-psp-x86_64-linux/bin/:$PATH cargo-psp
```
That `PATH` tomfoolery is needed in order to allow `cargo-psp` to find `prxgen`. Should we wrap `cargo-psp`?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 406129`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-psp

Reviewed-by: dtomvan <dtomvan@users.noreply.github.com>
