From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use --pipe instead of --pty in systemd-run
Date: Wed, 25 Oct 2023 16:42:44 +0000
Message-ID: <263360.c1779666364@nixpkgs.nixlore.dev>
In-Reply-To: <263360@nixpkgs.nixlore.dev>
References: <263360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263360#issuecomment-1779666364
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The main issue that I see is that this is essentially an issue with `--pipe`, and will probably affect any test that uses `nixos-rebuild`.
> 
> I think we have 2 ways to fix this:
> 1. Find the root cause that changes tty settings and fix it
> 2. Add the `stty -echo` command in the `nixos-rebuild` script or the test driver

I think we need to find the root cause. Adding a workaround to the test suite is bad because it can mask issues.
