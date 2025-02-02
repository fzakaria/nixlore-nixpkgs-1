From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInLinuxVM: fix simple build
Date: Sun, 02 Feb 2025 20:48:54 +0000
Message-ID: <378580.c2629549497@nixpkgs.nixlore.dev>
In-Reply-To: <378580@nixpkgs.nixlore.dev>
References: <378580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378580#issuecomment-2629549497
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing I found that `nixos/lib/make-*-disk-zfs-image` were broken, so fixed those.

They multi-variant can be tested with `nix-build nixos/release.nix -A amazonImageZfs`. This must have been broken for longer, I'm unclear why, because it is part of release.nix? Doesn't that mean it should *not* be broken? Edit: Also see #378799, which is equally odd that it was unnoticed.

> Hm. We possibly have cases where the code in `preVM` relies on coreutils on PATH. But.. those would already be broken right now, I guess. Not sure, will need to investigate.

Turns out not to be a problem. I don't exactly understand why, but everything I tested works now.
