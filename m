From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [Backport release-25.05] zed-editor: 0.189.5 -> 0.193.3
Date: Fri, 11 Jul 2025 12:17:02 +0000
Message-ID: <424297.c3062087983@nixpkgs.nixlore.dev>
In-Reply-To: <424297@nixpkgs.nixlore.dev>
References: <424297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424297#issuecomment-3062087983
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you read #416071, you'll see that this is not possible, as Rust 1.87+ is required to build Zed 0.190 and newer. For a moment I was hopeful that they reverted use of the std library function that increased the minimum supported Rust version, but it appears you did not even try to to build your branch before opening the PR.
```
zed-editor> error[E0658]: use of unstable library feature `anonymous_pipe`
zed-editor>   --> crates/util/src/shell_env.rs:74:32
zed-editor>    |
zed-editor> 74 |     let (mut reader, writer) = std::io::pipe()?;
zed-editor>    |                                ^^^^^^^^^^^^^
zed-editor>    |
zed-editor>    = note: see issue #127154 <https://github.com/rust-lang/rust/issues/127154> for more information
```
