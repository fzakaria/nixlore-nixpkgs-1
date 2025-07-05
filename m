From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: skip test test_open_workspace_with_directory
Date: Sat, 05 Jul 2025 10:23:45 +0000
Message-ID: <422680.c3038706540@nixpkgs.nixlore.dev>
In-Reply-To: <422680@nixpkgs.nixlore.dev>
References: <422680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422680#issuecomment-3038706540
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would suggest adding `cargoTestFlags = [ "--no-fail-fast" ];` as it costs a lot (1h+) to rebuild the package.

This will still cause the build to fail, just much later and wasting time.  Maybe you mean `--keep-going`, but that is not available for `cargo test`.

https://doc.rust-lang.org/cargo/commands/cargo-test.html#miscellaneous-options
> While `cargo test` involves compilation, it does not provide a `--keep-going` flag.
