From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: 3.0.10.1567 -> 4.0.0.748
Date: Mon, 08 Jan 2024 06:17:00 +0000
Message-ID: <278050.c1880438199@nixpkgs.nixlore.dev>
In-Reply-To: <278050@nixpkgs.nixlore.dev>
References: <278050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278050#issuecomment-1880438199
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Sonarr v4 should be a drop-in replacement for Sonarr v3, perhaps we can keep the current v3 `sonarr` package and instead introduce `sonarr_4` with backport to 23.11 release? And for 24.05, rename `sonarr_4` back to `sonarr`. This would allow upgrading to Sonarr v4 before 24.05 release, e.g. by setting `services.sonarr.package = pkgs.sonarr_4` for people on the stable 23.11 release.

>My suggestion would be that we merge this PR first, and then as one of the maintainers I'll definitely pursue getting the source build working based on your code.

FWIW here is my take on source build: https://github.com/tie-infra/nix-config/tree/5db5a22c753c4b15549c750f75802c0049ab5671/parts/sonarr-v4
It needs an update script and there are two minor workarounds for issues in the underlying Nix infrastructure for .NET, but those should be trivial to fix.
