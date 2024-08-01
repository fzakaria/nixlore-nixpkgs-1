From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Set literal NIX_PATH in 'other distro' docs
Date: Thu, 01 Aug 2024 09:29:09 +0000
Message-ID: <331433.c2262582678@nixpkgs.nixlore.dev>
In-Reply-To: <331433@nixpkgs.nixlore.dev>
References: <331433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331433#issuecomment-2262582678
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From what I can tell, nix is no longer setting the `NIX_PATH` env var for non-NixOS Linux distros.

I'm not sure what that means. `$NIX_PATH` was never set by default anywhere, but one can use it to override the search path set by `nix-path` in `nix.conf` or the `--nix-path` flag. There was a bug with the override logic that is now fixed in https://github.com/NixOS/nix/pull/11079

But instead of hardcoding it to a legacy value that may eventually get replaced with the XDG-compliant location, why not set `NIX_PATH=channel:nixpkgs-unstable`? (Overall I'd rather politely supersede all of the impure-for-no-good-reason `<nixpkgs>` stuff `nixos-rebuild` does with explicit calls to `lib.evalModules` by the user, but that's a can of worms for a different time.)
