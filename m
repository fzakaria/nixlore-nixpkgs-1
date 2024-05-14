From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] harmonia: 0.7.5 -> 0.8.0, migrate to by-name
Date: Tue, 14 May 2024 11:38:39 +0000
Message-ID: <311634.c2109980396@nixpkgs.nixlore.dev>
In-Reply-To: <311634@nixpkgs.nixlore.dev>
References: <311634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311634#issuecomment-2109980396
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a broken Rust test for `harmonia` that attempts to create `/nix/var` in the sandbox (at least in flake eval mode):

```
       >      Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/harmonia-b5ad695ee6d6ae56)
       >
       > running 1 test
       > terminate called after throwing an instance of 'nix::SysError'
       >   what():  error: creating directory '/nix/var': Permission denied
       > error: test failed, to rerun pass `-p harmonia --bin harmonia`
```

I think adding `doCheck = false;` could be interesting given that said test is redundant with the NixOS test suite.
