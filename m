From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.testers.runNixOSTest failure (OSError: AF_UNIX path too long) when test name is "long" on macOS
Date: Wed, 02 Oct 2024 13:10:01 +0000
Message-ID: <345911.c2388606764@nixpkgs.nixlore.dev>
In-Reply-To: <345911@nixpkgs.nixlore.dev>
References: <345911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345911#issuecomment-2388606764
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be related to the change that I once upstreamed to `nixos-rebuild`: https://github.com/NixOS/nixpkgs/blob/e46dc3b8343f627532ba881965b053d3bbec4235/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L438

The problem on macOS is often that you sometimes get extremely long tempdir prefixes out of `mktemp`, which *might* be the same problem here.

In `nixos-rebuild` this is solved by unsetting `TMPDIR` before calling `mktemp`.

Is this a helpful enough pointer for you to further debug this or do you need more assistance?
