From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crabfit-api: fix Rust 1.80.0 build regression
Date: Thu, 22 Aug 2024 03:52:24 +0000
Message-ID: <335472.c2303620874@nixpkgs.nixlore.dev>
In-Reply-To: <335472@nixpkgs.nixlore.dev>
References: <335472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335472#issuecomment-2303620874
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `cargo update --recursive time` work? I just learned about it recently in another update.

I had to relax the dependency on `chrono`, but it seems to work:
```bash
# Modify api/common/Cargo.toml to relax the dependency on chrono, then...
cargo update chrono
cargo update time@0.1.45 --precise 0.3.36
```
