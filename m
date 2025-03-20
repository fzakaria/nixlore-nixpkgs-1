From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use pkgconf as our pkg-config implementation
Date: Thu, 20 Mar 2025 12:33:15 +0000
Message-ID: <334195.c2740310180@nixpkgs.nixlore.dev>
In-Reply-To: <334195@nixpkgs.nixlore.dev>
References: <334195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334195#issuecomment-2740310180
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to try to summarise the result of the discussion we had last time this came up, which originated [here](https://gitlab.freedesktop.org/wlroots/wlroots/-/merge_requests/4859#note_2614865) and then led to some discussions (I think) on Matrix, that would have been in the staging channel around 2024-10-17.

Basically the reason for the Requires.private patch in Nixpkgs is to avoid unnecessary inputs.  Otherwise, if libA Requires.private libB, but doesn't link to it, any user of libA will also have to include a libB input to satisfy pkg-config, even if it doesn't use libB's headers or link to it.  We considered just removing the patch, but we felt the explosion of dependencies it would have added was infeasible.  The best idea we came up with was to have .pc files reference their `Requires` dependencies by absolute path, so they'd be picked up by Nix's reference scanning and included in the build closure.  This is not something that any pkg-config implementation currently supports, so we would need to try to change that.
