From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: explicitly tell FreeBSD cross that crypt is available
Date: Tue, 11 Jun 2024 17:06:37 +0000
Message-ID: <318166.c2161238730@nixpkgs.nixlore.dev>
In-Reply-To: <318166@nixpkgs.nixlore.dev>
References: <318166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318166#issuecomment-2161238730
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your interest! There's two ways you can test this out:

1. Build pkgsCross.x86_64-freebsd.perl on a linux machine and copy the resulting closure (a subset of the nix store via the `nix copy` or `nix-copy-closure` commands) to a FreeBSD machine, where it should Just Work.
2. Build a NixBSD VM from https://github.com/nixos-bsd/nixbsd which will construct an entire nixos-like VM with a FreeBSD kernel and a bunch of userland stuff, including perl. Perl + crypt is critical to the startup process, so if you get to the login prompt this PR is working :)
