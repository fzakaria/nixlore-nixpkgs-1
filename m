From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkg-config: Fix build on native FreeBSD
Date: Wed, 15 May 2024 01:59:12 +0000
Message-ID: <311782.r2056738081@nixpkgs.nixlore.dev>
In-Reply-To: <311782@nixpkgs.nixlore.dev>
References: <311782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311782#pullrequestreview-2056738081
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still required?

`-Wno-int-conversion` was added to `NIX_CFLAGS_COMPILE` in b9d1dde37ba8f039c28b3d38e85aa3c919740a2a and `pkgsLLVM.pkg-config` (on `x86_64` where clang 17 is used) currently builds fine for me:
https://github.com/NixOS/nixpkgs/blob/8e7b2d07dfd83280183acba611aec998d7a810e8/pkgs/development/tools/misc/pkg-config/default.nix#L40-L41
