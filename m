From: "MDM23" <MDM23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.80.0 breaks some packages
Date: Tue, 27 Aug 2024 10:03:00 +0000
Message-ID: <332957.c2312094631@nixpkgs.nixlore.dev>
In-Reply-To: <332957@nixpkgs.nixlore.dev>
References: <332957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2312094631
X-GitHub-Login: MDM23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is present in the `surrealist` version in master (currently at 2.0.6). I'm working on preparing an update for a while now (https://github.com/NixOS/nixpkgs/pull/335619). However, there are still some difficulties.

The newer versions require tauri 2.0. I managed to provide this version but this may conflicts with the changes in https://github.com/NixOS/nixpkgs/pull/335751. Still have to check this out in detail.

But more important, there is an issue with a missing optional dependency (`hyper-tls`). I believe that this has something to do with [this Cargo bug](https://github.com/rust-lang/cargo/issues/10801).
