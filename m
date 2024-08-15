From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanata: fix hash mismatch on case-insensitive filesystems
Date: Thu, 15 Aug 2024 12:28:31 +0000
Message-ID: <334347.c2291179077@nixpkgs.nixlore.dev>
In-Reply-To: <334347@nixpkgs.nixlore.dev>
References: <334347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334347#issuecomment-2291179077
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does upstream really intend for there to be two differently capitalized READMEs
> Where is `README.md` coming from actually? The native-windows-gui repo seems to only have `readme.md`s, though 1.0.13, the version on crates.io, is not a tag in the repo.

Oh, so by "upstream" you mean `native-windows-gui`?  I thought you meat `cargo` by "upstream" because the real issue is in `cargo`.

My understanding is that native-windows-gui's readme file is named `readme.md`, but `cargo` wants a `README.md`, so `cargo` generates a `README.md` from `readme.md` when publishing a crate.  That is exactly https://github.com/rust-lang/cargo/issues/14020.  You can verify this following [this command](https://github.com/NixOS/nixpkgs/pull/306546#discussion_r1584771680) on a case-sensitive FS.
