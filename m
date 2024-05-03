From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freebsd: Separate package set contents from construction
Date: Fri, 03 May 2024 12:36:17 +0000
Message-ID: <308138.c2092931715@nixpkgs.nixlore.dev>
In-Reply-To: <308138@nixpkgs.nixlore.dev>
References: <308138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308138#issuecomment-2092931715
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One great example of where the bleeding edge is desired is the kernel. If you're doing driver dev it would be totally desirable to build your kernel off of `main`. The kernel is part of the freebsd scope, and the applications that can best take advantage of the new kernel (libc and various other core userland libs!) are also in there.

The application for a config variable is nixos-style modular [configuration for nixbsd](https://github.com/nixos-bsd/nixbsd/blob/main/configurations/base/default.nix), where it makes sense that you're basically answering the question "what kind of FreeBSD am I installing?"

I am begrudgingly amenable to not merging this PR and moving the version selection logic into nixbsd, but it will create a weird situation where there are two supported versions of FreeBSD - I don't particularly want to compromise on this aspiration - but no way to access the non-default one without overriding the entire source derivation or using an entirely separate repository, leading to basically untested code on the nixpkgs side.
