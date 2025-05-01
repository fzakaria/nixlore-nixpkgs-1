From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils-unwrapped-all-targets: per-target gas
Date: Thu, 01 May 2025 11:29:03 +0000
Message-ID: <394294.c2844677090@nixpkgs.nixlore.dev>
In-Reply-To: <394294@nixpkgs.nixlore.dev>
References: <394294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394294#issuecomment-2844677090
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to mostly work.

There is a single issue in that pwntools will not try to look for a multiarch ld. It will only first look for something matching e.g. `cris*linux*-objdump` in `$PATH`. Only if the current architecture matches the target architecture will it try looking for a plain `ld`.

I'm not sure how that should be handled. The most robust way might be to make a symlink from `ld` to `mips-unknown-linux-gnu-ld` (and similarly for the other tools)?

The list of binutils used by pwntools: `as`, `ld`, `objcopy`, `objdump`, `readelf`, `strip`.
