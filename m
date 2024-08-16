From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-melt: bump deps harder to fix rust 1.80 build
Date: Fri, 16 Aug 2024 12:11:46 +0000
Message-ID: <335060.c2293395156@nixpkgs.nixlore.dev>
In-Reply-To: <335060@nixpkgs.nixlore.dev>
References: <335060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335060#issuecomment-2293395156
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went down a rabbit hole and did some cargo archeology and I think I understand why: `cargo update` is executed "conservatively" since https://github.com/rust-lang/cargo/issues/613, https://github.com/rust-lang/cargo/pull/614 (10 years ago, whew). Basically, `cargo update time` will try its best to not bump the dependencies of `time`. This restricts the amount that `time` itself can be updated. In order to get the really latest version, one has to add a `--recursive` flag (which used to be called `--aggressive`):
```
cargo update time --recursive
```
Only by doing this can we ensure that `time` is updated to the latest semver compatible version. In our case, I can reproduce that:
- without `--recursive`, `time` only gets updated to `0.3.26`
- with `--recursive`, `time` gets updated to the latest `0.3.36` with a couple of other dependencies updated
