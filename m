From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Fix locale archive path
Date: Sun, 02 Feb 2025 19:21:56 +0000
Message-ID: <375062.c2629521853@nixpkgs.nixlore.dev>
In-Reply-To: <375062@nixpkgs.nixlore.dev>
References: <375062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375062#issuecomment-2629521853
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't think this is a good way to do it. On NixOS, not a single thing touches `/usr` except `/usr/bin/env`.

I also don't think it would break functionality for a lot of non-nixos users, as they can't be running `systemd` from nix. So they might as well use their native `localectl` implementation.

The proper way to fix it is to upstream a fix into systemd. I know that would take a lot of time, so I think patching systemd is a better solution.
