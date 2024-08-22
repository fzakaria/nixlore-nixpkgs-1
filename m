From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: provide debug symbols on darwin
Date: Thu, 22 Aug 2024 20:28:31 +0000
Message-ID: <327136.c2305573640@nixpkgs.nixlore.dev>
In-Reply-To: <327136@nixpkgs.nixlore.dev>
References: <327136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327136#issuecomment-2305573640
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mic92 it does -- I made a test repo that uses this branch and builds an example package:
- on x86_64-linux in debug mode
- on x86_64-linux in release mode
- on x86_64-linux using `sysroot` (it's a `no_std` package) in debug mode
- on x86_64-linux using `sysroot` (it's a `no_std` package) in release mode
- on aarch64-darwin in release mode
- on aarch64-darwin in debug mode and verifies that the `.dSYM` files are populated

As you can see, it's passing (I just ran it specifically for this comment): https://github.com/n8henrie/nix-rust-debug-info/actions/runs/10515059576. I have also tested locally on aarch64-darwin and aarch64-linux.

We're currently unable to compile `sysroot` packages on darwin due to: https://github.com/NixOS/nixpkgs/issues/330036, so I'm not testing that.

I'm interested in adding some tests for this, but there is a lot I don't understand about how these tests would work (nixos tests inapplicable as it's a darwin issue), and the rust tests are currently failing as is (before this PR). Opened an issue for this as well: https://github.com/NixOS/nixpkgs/issues/336578
