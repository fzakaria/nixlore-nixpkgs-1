From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libx{dmcp,au,cb,11,ext}: refactor and move to pkgs/by-name from xorg namespace
Date: Wed, 06 Aug 2025 01:18:30 +0000
Message-ID: <402103.c3157107919@nixpkgs.nixlore.dev>
In-Reply-To: <402103@nixpkgs.nixlore.dev>
References: <402103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402103#issuecomment-3157107919
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here is the culprit:
```diff
$ diff --recursive result*-dev/nix-support/propagated-build-inputs
1c1
< /nix/store/l1qkka1svxk8s0myynmb6kgl0ni19mjk-xorgproto-2024.1
< /nix/store/y91x77rjip3i5zdza2ikf2lj80qc0286-libxcb-1.17.0-dev 
< /nix/store/pahwl2rq51dmwrn8czks27yy3sa3byg9-libX11-1.8.12
\ No newline at end of file
---
> /nix/store/qhvm95gw289avzqxyy1mlwgd4bv6bqxm-xorgproto-2024.1
> /nix/store/jg82g4pgsw4ykcdwgaf2h6dzcwwlb03d-libx11-1.8.12
\ No newline at end of file
```
I really should've looked into the xorg `builder.sh`

https://github.com/NixOS/nixpkgs/blob/52b60bbd9f7e65cb36887875f860506bdccd4daa/pkgs/servers/x11/xorg/builder.sh#L1-L25
