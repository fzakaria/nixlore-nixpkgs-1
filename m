From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.{importCargoLock, fetchCargoVendor}: remove broken symlinks before copying tree
Date: Sat, 15 Mar 2025 00:23:04 +0000
Message-ID: <379049.c2726052849@nixpkgs.nixlore.dev>
In-Reply-To: <379049@nixpkgs.nixlore.dev>
References: <379049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379049#issuecomment-2726052849
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this wasn't completely correct.
See https://github.com/NixOS/nixpkgs/issues/389638

e.g. this symlink
`git/some-hash/x11-dl/src/xf86vmode.rs -> git/some-hash/src/xf86vmode.rs`
doesn't get resolved to a file by `copytree`, when trying to copy the `git/some-hash/x11-dl` tree.

I'll try to come up with something.
Maybe bash-script's method was better.
