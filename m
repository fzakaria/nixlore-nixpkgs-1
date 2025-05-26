From: "TuxCoder" <TuxCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stalwart-mail: malloc errors
Date: Mon, 26 May 2025 18:49:13 +0000
Message-ID: <411146.c2910448586@nixpkgs.nixlore.dev>
In-Reply-To: <411146@nixpkgs.nixlore.dev>
References: <411146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411146#issuecomment-2910448586
X-GitHub-Login: TuxCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yuyuyureka  thanks for the fast response!

`rust-jemalloc-sys-unprefixed` is compiling, ~1h will have a result

> But it compiles its own vendored version of jemalloc, which does not have the same fixes as our nixpkgs version of jemalloc. The purpose of rust-jemalloc-sys is to create the link between the jemallocator Rust crate and our jemalloc package.

Interesting, sounds all like a lot of linking / malloc fun :)

> For the actual issue, I think it's exactly this one: https://github.com/facebook/rocksdb/issues/10798
The real question is why it was not happening before

I also found that, but was thinking it's more likely this patch as it triggers it for me nearly 100%
