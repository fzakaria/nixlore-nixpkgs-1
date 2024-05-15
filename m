From: "muggenhor" <muggenhor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: prevent install phase from touching files outside of Nix store
Date: Wed, 15 May 2024 14:08:57 +0000
Message-ID: <311918.c2112655442@nixpkgs.nixlore.dev>
In-Reply-To: <311918@nixpkgs.nixlore.dev>
References: <311918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311918#issuecomment-2112655442
X-GitHub-Login: muggenhor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have the Nix build sandbox disabled? If not may be a Nix bug here as well.

Looks like it yes ([from Debian pkg](https://salsa.debian.org/debian/nix/-/blob/5afb20ecf3d762e70adba1e08bf81e96df0a5f19/debian/nix.install.files/nix.conf)):
```console
$ cat /etc/nix/nix.conf
# see https://nixos.org/nix/manual/#sec-conf-file

# So far the sandbox feature does not seem to work on Debian:
# https://github.com/NixOS/nixpkgs/pull/47794#issuecomment-429575989
sandbox = false
```

So likely not a Nix bug.
