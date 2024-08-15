From: "eriedaberrie" <eriedaberrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: fix bootstrap tarball with non-default steamroot
Date: Thu, 15 Aug 2024 06:54:49 +0000
Message-ID: <303787.c2290776672@nixpkgs.nixlore.dev>
In-Reply-To: <303787@nixpkgs.nixlore.dev>
References: <303787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303787#issuecomment-2290776672
X-GitHub-Login: eriedaberrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix's Steam defaults its files to .local/share/Steam, but it can be changed to anywhere, and Steam determines the location of those files at launch by checking where the symlink at `~/.steam/steam` points (I erroneously used `~/.steam/root` in the original commit which I believe is outdated now so I changed that). Thus we should use the symlink to avoid hardcoded paths.
