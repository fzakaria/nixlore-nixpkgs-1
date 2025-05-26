From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stalwart-mail: malloc errors
Date: Mon, 26 May 2025 18:40:47 +0000
Message-ID: <411146.c2910429396@nixpkgs.nixlore.dev>
In-Reply-To: <411146@nixpkgs.nixlore.dev>
References: <411146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411146#issuecomment-2910429396
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does someone know what it means to replace the rust alloc with rust-jemalloc-sys instant of default glibc malloc?

This is a misrepresentation of the change.
Adding the rust-jemalloc-sys itself does not change the allocator at all.
stalwart already used jemalloc in some capacity before the change:
https://github.com/stalwartlabs/stalwart/blob/1df88433b2a406fb94af9be17025c9bd6f9198c5/crates/main/src/main.rs#L21
But it compiles its own vendored version of jemalloc, which does not have the same fixes as our nixpkgs version of jemalloc. The purpose of rust-jemalloc-sys is to create the link between the jemallocator Rust crate and our jemalloc package.

For the actual issue, I think it's exactly this one: https://github.com/facebook/rocksdb/issues/10798
The real question is why it was _not_ happening before
