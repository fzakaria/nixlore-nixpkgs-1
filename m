From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: allow building with ld.lld (for LTO)
Date: Mon, 21 Oct 2024 19:26:45 +0000
Message-ID: <344665.c2427542133@nixpkgs.nixlore.dev>
In-Reply-To: <344665@nixpkgs.nixlore.dev>
References: <344665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344665#issuecomment-2427542133
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The problem it refers to seems to be that `buildPackages` are in PATH, which messes up the autodetection of what tools to use in the Linux build system.
> 
> But they're not going to be autodetected if we're explicitly setting them to the prefixed versions?

I looked into this and we don't have to set them at all! We only need to set `CROSS_COMPILE` to the right target prefix and everything works out correctly. This simplifies everything a lot. See the last patch.

I'm currently compiling some kernels, but so far it looks good. Testing is welcome!

@alyssais If this approach works out, I'll squash the commits.
