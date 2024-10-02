From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate `pkgs/top-level/impure.nix`
Date: Wed, 02 Oct 2024 11:10:10 +0000
Message-ID: <339635.c2388382391@nixpkgs.nixlore.dev>
In-Reply-To: <339635@nixpkgs.nixlore.dev>
References: <339635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339635#issuecomment-2388382391
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the big problems here is that it's incredibly awkward to specify config with the flakes interface; compare `NIXPKGS_ALLOW_UNFREE=1 nix run --impure nixpkgs#pkg` with `nix run --impure --expr 'with import (builtins.getFlake "nixpkgs") { config.allowUnfree = true; system = builtins.currentSystem; }; pkg'`. We really need something with better ergonomics there to deprecate these, even for end users.
