From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jbigkit: add Archlinux patches, build shared object, set broken on Darwin
Date: Wed, 02 Oct 2024 12:46:17 +0000
Message-ID: <345659.c2388560265@nixpkgs.nixlore.dev>
In-Reply-To: <345659@nixpkgs.nixlore.dev>
References: <345659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345659#issuecomment-2388560265
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume the only part of this that breaks macOS is the shared library changes? Could we just drop that for now, or do you need it? It should be easy to adapt to macOS, though.

Yes. The library now build `.so` files in place of `.a` files. To make it work on macOS, it would imply to rewrite some patches and use `.dylib`.

This is basically what the macports patches in https://github.com/macports/macports-ports/tree/master/graphics/jbigkit/files are doing, but since there's the `Archlinux` patches applied too, they need a rewrite.
