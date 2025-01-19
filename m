From: "LongHairedHacker" <LongHairedHacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backport 364050: Update armv5 and armv6 bootstrap tools
Date: Sun, 19 Jan 2025 12:47:22 +0000
Message-ID: <373817.c2600846079@nixpkgs.nixlore.dev>
In-Reply-To: <373817@nixpkgs.nixlore.dev>
References: <373817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373817#issuecomment-2600846079
X-GitHub-Login: LongHairedHacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have much time at the moment, but I gave it quick test on of my homelab machines:
```
$ nix-build "https://github.com/symphorien/nixpkgs/archive/refs/heads/update-armv56_bootstrap_tools_24.11.zip"  --quiet -A stdenv --system armv6l-linux --attr hello

[~12 hours later]

/nix/store/i7hr8c231pa1j3jx7wz4gw82fqid4d5w-stdenv-linux
/nix/store/9xw196ip7y571x1jv9p6zdpqkr0bnm8c-hello-2.12.1

$ file /nix/store/9xw196ip7y571x1jv9p6zdpqkr0bnm8c-hello-2.12.1/bin/hello
/nix/store/9xw196ip7y571x1jv9p6zdpqkr0bnm8c-hello-2.12.1/bin/hello: ELF 32-bit LSB executable, ARM, EABI5 version 1 (SYSV), dynamically linked, interpreter /nix/store/7yhdqp096cgam4lqmji90ps597hrphay-glibc-2.40-36/lib/ld-linux-armhf.so.3, for GNU/Linux 3.10.0, not stripped

$ /nix/store/9xw196ip7y571x1jv9p6zdpqkr0bnm8c-hello-2.12.1/bin/hello
Hello, world!
```

Looks okay from here.
