From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.etebase (for etesync-dav)
Date: Tue, 23 Jul 2024 18:20:56 +0000
Message-ID: <328382.c2245945608@nixpkgs.nixlore.dev>
In-Reply-To: <328382@nixpkgs.nixlore.dev>
References: <328382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328382#issuecomment-2245945608
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looked through `etebase` upstream and there is an issue about it:
https://github.com/etesync/etebase-py/issues/50

It mentioned that support for python312 in `rust-cpython` (that is used in `flapigen-rs`) is unlikely.
But 3 week ago PR was merged that supposedly fixed python312 support (also has something related to `_PyUnicode_Ready` from this error):
https://github.com/dgrunwald/rust-cpython/pull/295
Tag with fix:
https://github.com/dgrunwald/rust-cpython/tree/0.7.2

So there may be an upstream fix, if somebody who understands it all can pass it through `flapigen-rs` and `etebase-py`.
