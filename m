From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: allow duplicated dependencies
Date: Sun, 04 May 2025 14:46:07 +0000
Message-ID: <387337.c2849258426@nixpkgs.nixlore.dev>
In-Reply-To: <387337@nixpkgs.nixlore.dev>
References: <387337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387337#issuecomment-2849258426
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a commit which makes it so that each `source` has its own directory in `$out/source-$ind` where `$ind` is assigned to a source based on order of appearance.
Because `source.crates-io` is already internally defined, it deserves special handling.
To facilitate this, I reserved it to be `ind = 0`.

Reminder: this does not touch the FOD part of the package: meaning that we don't have to worry about breaking any hashes.

Also, I migrated to using `tomli_w` for writing the config file, instead of just appending lines.
