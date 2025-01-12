From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/renovate: Fix ShellCheck issue
Date: Sun, 12 Jan 2025 12:00:11 +0000
Message-ID: <373131.c2585704633@nixpkgs.nixlore.dev>
In-Reply-To: <373131@nixpkgs.nixlore.dev>
References: <373131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373131#issuecomment-2585704633
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My runs of `nix-build -A nixosTests.renovate` got stuck in a loop, with the last two lines repeating seemingly indefinitely:
[…]

Turns out `systemd.enableStrictShellChecks = true` _itself_ was causing the boot to hang!
