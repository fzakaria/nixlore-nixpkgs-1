From: "tb148" <tb148@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: add package system support
Date: Sat, 11 Jul 2026 15:08:30 +0000
Message-ID: <373716.c4947004102@nixpkgs.nixlore.dev>
In-Reply-To: <373716@nixpkgs.nixlore.dev>
References: <373716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373716#issuecomment-4947004102
X-GitHub-Login: tb148
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rc-zb I think I now understand why the test failed to write to `blueboxes.rktd`
- The `racket-index` package itself provides `blueboxes.rktd` in its sources
- `make-package.nix` puts it in the nix store, which changes its permissions to read-only (as all files in the nix store are)
- `pkg-install` then copies from the nix store, so a read-only `blueboxes.rktd` ends up in `$out/share`
- Finally, during setup, racket tries to overwrite this file but fails to do so due to the file being read-only
