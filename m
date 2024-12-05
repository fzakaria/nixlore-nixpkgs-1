From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-secrets: 9.6 -> 10.3
Date: Thu, 05 Dec 2024 23:18:33 +0000
Message-ID: <356025.rc1872297609@nixpkgs.nixlore.dev>
In-Reply-To: <356025.r2483211729@nixpkgs.nixlore.dev>
References: <356025@nixpkgs.nixlore.dev> <356025.r2483211729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356025#discussion_r1872297609
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zxcvbn-rs-py/Cargo.lock b/pkgs/development/python-modules/zxcvbn-rs-py/Cargo.lock

We shouldn't be vendoring Cargo.lock here. It [doesn't seem](https://github.com/fief-dev/zxcvbn-rs-py/blob/v0.1.1/Cargo.toml) upstream is using git dependencies -- and even they were, we have [`fetchCargoVendor`](https://github.com/NixOS/nixpkgs/blob/61194a6d4b7dc5fb8faf8aaa4f802a7063bbe774/doc/languages-frameworks/rust.section.md#compiling-non-rust-packages-that-include-rust-code-compiling-non-rust-packages-that-include-rust-code) now
