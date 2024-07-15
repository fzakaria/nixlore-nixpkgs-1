From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ghidra package isn't running on macOS?
Date: Mon, 15 Jul 2024 23:03:13 +0000
Message-ID: <327500.c2229591804@nixpkgs.nixlore.dev>
In-Reply-To: <327500@nixpkgs.nixlore.dev>
References: <327500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327500#issuecomment-2229591804
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does something like `nix run nixpkgs#ghidra` work? If so, this _may_ be a nix-darwin issue and not a NixOS issue. Doesn't mean we can't debug it but definitely need some more information. I always test Ghidra changes on macOS before pushing PRs.

IIRC the way nix-darwin works is that it symlinks applications into a folder under `Applications` called `Nix Applications` or something along those lines. Unfortunately, they will not be indexed in spotlight. (I also wonder if pinning it to the dock will pin a _specific Nix store path_ rather than just the symlink, but I don't have a good way to test that.)
