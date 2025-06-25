From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guix: 1.4.0 -> 1.4.0-unstable-2025-06.24
Date: Wed, 25 Jun 2025 02:23:09 +0000
Message-ID: <419555.c3002436297@nixpkgs.nixlore.dev>
In-Reply-To: <419555@nixpkgs.nixlore.dev>
References: <419555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419555#issuecomment-3002436297
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[ofborg says](https://logs.ofborg.org/?attempt_id=024f97ef-cc32-4e51-8bb5-45649292a920&key=nixos%2Fnixpkgs.419555):
```
In file included from nix/libutil/seccomp.cc:3:
./nix/libutil/seccomp.hh:209:5: error: 'uint32_t' does not name a type
  209 |     uint32_t low; /* inclusive */
      |     ^~~~~~~~
./nix/libutil/seccomp.hh:7:1: note: 'uint32_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
    6 | #include <linux/filter.h>
  +++ |+#include <cstdint>
    7 | 
```
This is the new seccomp filter addressing the vulnerability. I took a look at the code and the error seems accurate; not sure how the Guix-built Guix is satisfying this. I’ll ask on the Guix side (edit: [asked](https://codeberg.org/guix/guix/pulls/788#issuecomment-5555228)).
