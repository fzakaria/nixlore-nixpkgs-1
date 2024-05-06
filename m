From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysbench: Use vendored statically linked libck
Date: Mon, 06 May 2024 22:28:25 +0000
Message-ID: <309564.c2097035652@nixpkgs.nixlore.dev>
In-Reply-To: <309564@nixpkgs.nixlore.dev>
References: <309564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309564#issuecomment-2097035652
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for posterity: `pkgs.libck` actually does have static lib outputs:
```console
❯ ls $(nix build nixpkgs#libck --print-out-paths --no-link)/lib
libck.a  libck.so  libck.so.0  libck.so.0.7.1  pkgconfig
```
But its pkg-config file (`pkgconfig/ck.pc`) isn't configured so that `pkg-config --libs ck --static` returns linker flags that use `libck.a`. 

I don't see a good way to get `sysbench`'s build to use the "system" provided `libck.a` — we could [override `CK_LIBS`](https://github.com/akopytov/sysbench/blob/9ffd5873cf217307557e20e8a4360c4994630146/m4/sb_concurrency_kit.m4#L40-L41) manually but that seems like a worse solution than using the bundled `libck` (as you've done in this PR).
