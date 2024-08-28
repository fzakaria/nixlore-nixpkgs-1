From: "kornelski" <kornelski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cargoHash` might be different on linux and darwin systems
Date: Wed, 28 Aug 2024 23:48:50 +0000
Message-ID: <308089.c2316423104@nixpkgs.nixlore.dev>
In-Reply-To: <308089@nixpkgs.nixlore.dev>
References: <308089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308089#issuecomment-2316423104
X-GitHub-Login: kornelski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo's dependency resolution is platform-independent (`Cargo.lock` contains the superset of all dependencies for all platforms at the same time). The crate tarballs contain only source code.

However, the tarballs are written out to the local file system by Cargo. If the tarball contains files `Foo` and `fOO`, then Cargo will make two separate files on case-sensitive file systems (usually Linux) and only one file on case-insensitive file systems (usually macOS and Windows). 

There are many old packages with such error, because when Windows or macOS users had a file named `cargo.toml` on disk, Cargo would be able to read it as `Cargo.toml` it asked for, but then it would scan the directory to discover and package other files, and it would make a Linux-centric assumption that `cargo.toml` is a different file that hasn't been packaged yet. Same thing systematically happened with `readme.md` vs `README.md` packaged twice.
