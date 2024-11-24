From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {gama-tui,gocovsh,golds,pkgsite,tcount}: init
Date: Sun, 24 Nov 2024 05:43:32 +0000
Message-ID: <358316.c2495826010@nixpkgs.nixlore.dev>
In-Reply-To: <358316@nixpkgs.nixlore.dev>
References: <358316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358316#issuecomment-2495826010
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated passthru.updateScript to use `nix-update` instead of unstableGitUpdater, as I can run it myself from the command line.

> Could you add passthru.tests?

- Added version checks for gocovsh, golds.
- gama-tui has no cli, so we can't check for version.
- pkgsite has no version command in the cli.
- tcount has no tags (but internally it is version `0.1.0`), `nix-update` will overwrite the version to be `0-unstable-*` instead of `0.1.0-unstable-*`. Thus it is not possible to do version check for this without hardcoding the version inside the derviation or writing a custom update script.
