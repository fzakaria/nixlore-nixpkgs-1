From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate packaging Rust crates separately
Date: Wed, 18 Sep 2024 09:51:18 +0000
Message-ID: <333702.c2358012510@nixpkgs.nixlore.dev>
In-Reply-To: <333702@nixpkgs.nixlore.dev>
References: <333702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333702#issuecomment-2358012510
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can’t dynamically link crates that are not prepared for this since generics don’t work through shared objects.

I'm aware literal ELF shared objects wouldn't work (without horrendous hacks) but I seemed to recall Rust had a format similar to `rlib` where monomorphic code was in a dynamically-linkable format, and polymorphic code was in a similar format as in `rlib` and ready to be monomorphised and embedded into its reverse dependency.

[The book](https://doc.rust-lang.org/reference/linkage.html) doesn't mention it though, so I may have misremembered a proposal which didn't land (yet?)
