From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conduwuit: init at 0.4.6
Date: Tue, 03 Sep 2024 14:48:41 +0000
Message-ID: <339260.c2326725467@nixpkgs.nixlore.dev>
In-Reply-To: <339260@nixpkgs.nixlore.dev>
References: <339260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339260#issuecomment-2326725467
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently getting the following on aarch64-darwin if `enableJemalloc` is true (works fine without):

```
       > error: test failed, to rerun pass `-p conduit --bin conduit`
       >
       > Caused by:
       >   process didn't exit successfully: `/private/tmp/nix-build-conduwuit-0.4.6.drv-0/source/target/aarch64-apple-darwin/release/deps/conduit-c8303cb4f61487aa --test-threads=12` (signal: 11, SIGSEGV: invalid memory reference)
```

Edt: this is a known issue of unprefixed jemalloc on darwin, unfortunately rocksdb does not support prefixed jemalloc so just like upstream conduwuit I disabled jemalloc for rocksdb on darwin
