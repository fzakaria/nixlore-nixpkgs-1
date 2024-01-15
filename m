From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] In-kernel Rust on Linux (Optional) (2nd Attempt)
Date: Mon, 15 Jan 2024 12:53:08 +0000
Message-ID: <272029.c1892123310@nixpkgs.nixlore.dev>
In-Reply-To: <272029@nixpkgs.nixlore.dev>
References: <272029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272029#issuecomment-1892123310
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that ec2016dda402ded1261d2af0e29d02506b191eab `doc: explain how to enable Rust support in the Linux kernel` broke `nixosTests.man` build in `staging` as:

```
$ nix build --no-link -f. nixosTests.man
...
RuntimeError: failed to render manual manual.md
error:
        failed to render manual manual.md

caused by:
        processing included file configuration/configuration.md from line 41

caused by:
        processing included file configuration/linux-kernel.chapter.md from line 15

caused by:
        heading in line 95 does not have an id
```
