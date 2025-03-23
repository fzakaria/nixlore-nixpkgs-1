From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.watchdog: fix build
Date: Sun, 23 Mar 2025 20:24:57 +0000
Message-ID: <391331.c2746405587@nixpkgs.nixlore.dev>
In-Reply-To: <391331@nixpkgs.nixlore.dev>
References: <391331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391331#issuecomment-2746405587
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn’t the appropriate place to work around this issue. The existing instances of the pattern in Nixpkgs are basically all there to work around an issue with unreasonably low macOS limits and Hydra not using the daemon that was resolved at the NixOS infra level; see https://github.com/NixOS/nixpkgs/pull/351783 for what led to that investigation. (I should rebase that PR to drop the existing instances at some point.)

Nix already raises the limit for the daemon in its shipped systemd service and launchd daemon definitions. This issue with single‐user mode should be addressed in Nix by having it raise the limit to match the one it ships for the daemon, to increase uniformity of the build environment. Failing that, I would recommend just adjusting your system configuration. If we do work around the Nix bug, it should be in `stdenv`, not individual packages.
