From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.testers.runNixOSTest failure (OSError: AF_UNIX path too long) when test name is "long" on macOS
Date: Sun, 30 Mar 2025 14:21:04 +0000
Message-ID: <345911.c2764585450@nixpkgs.nixlore.dev>
In-Reply-To: <345911@nixpkgs.nixlore.dev>
References: <345911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345911#issuecomment-2764585450
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zupo You are correctly setting `TMPDIR` *outside* the sandbox, but the command suggests that the test runs inside the sandbox. So this means you would have to set `TMPDIR` inside the sandbox.

This can be done e.g. with a quick override if you like to test it, like `test.overrideAttrs (_: { TMPDIR = "/tmp"; }` (nothing for production, but it might help as a quick fix before we fixed it for good)

@krostar plz note that you nowadays also need to start the network target, like [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/bittorrent.nix#L153).
