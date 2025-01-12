From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse: 5.3.0 -> 6.0.1
Date: Sun, 12 Jan 2025 07:46:38 +0000
Message-ID: <361181.c2585626473@nixpkgs.nixlore.dev>
In-Reply-To: <361181@nixpkgs.nixlore.dev>
References: <361181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361181#issuecomment-2585626473
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the problem is the copy operation from [here](https://github.com/NixOS/nixpkgs/blob/607aeee18d5c4de0cddfdfbebd595930051c9618/pkgs/build-support/rust/import-cargo-lock.nix#L194) that wants to derefence the symlink. Interestingly, sigp [knows about the problematic file](https://github.com/sigp/xdelta3-rs/blob/main/Cargo.toml#L11) (Note: sigp has build a crate around the original xdelta3 and pinned to a certain revision, this other [rev](https://github.com/jmacd/xdelta/commit/7508fd2a823443b1f0173ca361620f21d62a7d37) does not have this dangling symlink).

I don't know what the best approach is. I guess the `cp` is fine (and too deep) to modify it, maybe some nixpkgs Rust maintainer knows better. Excluding a file that a also excluded in the cargo.toml during the copy operation would be great. Maybe building `xdelta3-rs` ourselves before feeding it into lighthouse would work well. I guess we could then just remove the file upfront (after unpacking?).
