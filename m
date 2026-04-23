From: "nakato" <nakato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/make-btrfs-fs: Images have non root uid/gid
Date: Thu, 23 Apr 2026 02:24:17 +0000
Message-ID: <401263.c4301326442@nixpkgs.nixlore.dev>
In-Reply-To: <401263@nixpkgs.nixlore.dev>
References: <401263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401263#issuecomment-4301326442
X-GitHub-Login: nakato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: 

https://bugs-devel.debian.org/cgi-bin/bugreport.cgi?bug=1081976
https://github.com/wolfcw/libfaketime/issues/476

Caused by changes to how file tree walking is performed.
https://github.com/kdave/btrfs-progs/commit/c6464d3

This is the patch I use to work around it for now. 
https://github.com/nakato/nixos-sbc/blob/main/modules/sbc/bootstrap/mkfs-btrfs-force-root-ownership-and-time.patch
