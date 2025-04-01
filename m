From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils: error in tests/ls/acl.sh test
Date: Tue, 01 Apr 2025 08:31:30 +0000
Message-ID: <394953.c2768594853@nixpkgs.nixlore.dev>
In-Reply-To: <394953@nixpkgs.nixlore.dev>
References: <394953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394953#issuecomment-2768594853
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am reopening this, because I hit the same issue when building `coreutils` on `aarch64-linux` Ubuntu via Nix.

It seems that ofborg is skipping this particular test:
```
acl.sh: skipped test: This test requires a local user named bin.
SKIP: tests/ls/acl.sh
```
Maybe there is something weird with the Debian/Ubuntu ACLs?

Or is that because I used single-user Nix installation via `sh <(curl -L https://nixos.org/nix/install) --no-daemon`?

In any case, I guess we should (conditionally?) patch the `coreutils` to not run the `tests/ls/acl.sh` test?
