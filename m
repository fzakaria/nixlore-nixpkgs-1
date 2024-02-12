From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] libgit2: drop all old versions
Date: Mon, 12 Feb 2024 16:45:47 +0000
Message-ID: <288149.r1875709602@nixpkgs.nixlore.dev>
In-Reply-To: <288149@nixpkgs.nixlore.dev>
References: <288149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288149#pullrequestreview-1875709602
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not that surprising actually. All rust programs will use `libgit2-sys` which checks for a [certain version of libgit2](https://github.com/rust-lang/git2-rs/blob/master/libgit2-sys/build.rs). If it doesn't find it, the vendored libgit2 source is built from scratch.
