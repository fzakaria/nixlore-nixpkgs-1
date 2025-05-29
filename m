From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xh: http version field missing in request on darwin x86_64 release builds
Date: Thu, 29 May 2025 16:13:30 +0000
Message-ID: <412076.c2919898573@nixpkgs.nixlore.dev>
In-Reply-To: <412076@nixpkgs.nixlore.dev>
References: <412076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412076#issuecomment-2919898573
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Xuanwo 

I was also able to reproduce this without nixpkgs - or at least I think that I did without nixpkgs? This is what I tried: I installed rustup via nixpkgs, and then installed the exact same rust version that nixpkgs 25.05 has via rustup, which was able to reproduce the bug using [this reproduction](https://gitlab.com/cromulentbanana/reqwest-macosx86-bug).

```fish
❯ nix run --eval-system x86_64-darwin  github:NixOS/nixpkgs/release-25.05#rustc -- --version
rustc 1.86.0 (05f9846f8 2025-03-31) (built from a source tarball)
❯ nix shell --eval-system x86_64-darwin  github:NixOS/nixpkgs/release-25.05#rustup
❯ rustup install 1.86.0
❯ rustup default 1.86.0
❯ rustc --version
rustc 1.86.0 (05f9846f8 2025-03-31)
❯ cargo --version
cargo 1.86.0 (adf9b6ad1 2025-02-28)
❯ URL=http://localhost:11111 cargo run --release
    Finished `release` profile [optimized + debuginfo] target(s) in 0.16s
     Running `target/release/reqwest-macosx86-bug`
Going go download http://localhost:11111

Request is [Request { method: GET, url: Url { scheme: "http", cannot_be_a_base: false, username: "", password: None, host: Some(Domain("localhost")), port: Some(11111), path: "/", query: None, fragment: None }, headers: {} }]

Vesion is [HTTP/1.1]

Response is [Err(reqwest::Error { kind: Request, url: "http://localhost:11111/", source: TimedOut })]


thread 'main' panicked at src/main.rs:21:43:
fnord: reqwest::Error { kind: Request, url: "http://localhost:11111/", source: TimedOut }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


# Still missing version number in request
❯ nc -l 11111
GET / 
accept: */*
host: localhost:11111
```
