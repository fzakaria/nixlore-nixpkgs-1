From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `tmp.nix`: mount `/tmp` on a `tmpfs`
Date: Wed, 11 Sep 2024 02:49:41 +0000
Message-ID: <338181.c2342507409@nixpkgs.nixlore.dev>
In-Reply-To: <338181@nixpkgs.nixlore.dev>
References: <338181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338181#issuecomment-2342507409
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (b) it makes it more likely that moving/copying things into the store at the end doesn’t cross a file system boundary.

Actually the sandbox's bind mounts on Linux will still make writing to `$out` cross a file system boundary no matter the host layout. Also, even if you disable sandboxing, because of the ro bind mount of `/nix/store` that NixOS does on boot, you'd have to have `TMPDIR` in `/nix/store/` somewhere, which currently gives me a `Read-only file system` error even if I create `/nix/store/tmp` before installing NixOS :P
