From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use --pipe instead of --pty in systemd-run
Date: Wed, 25 Oct 2023 16:40:12 +0000
Message-ID: <263360.c1779662539@nixpkgs.nixlore.dev>
In-Reply-To: <263360@nixpkgs.nixlore.dev>
References: <263360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263360#issuecomment-1779662539
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main issue that I see is that this is essentially an issue with `--pipe`, and will probably affect any test that uses `nixos-rebuild`.

I think we have 2 ways to fix this:
1. Find the root cause that changes tty settings and fix it
2. Add the `stty -echo` command in the `nixos-rebuild` script or the test driver
