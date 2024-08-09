From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Fri, 09 Aug 2024 19:18:53 +0000
Message-ID: <332229.c2278594258@nixpkgs.nixlore.dev>
In-Reply-To: <332229@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#issuecomment-2278594258
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha! I've found the problem I think... that file `/nix/store/1vgw377741i15sq8z97shln7k62awwks-google-chrome-127.0.6533.88/share/google/chrome/google-chrome` is a bash script that starts `#!/bin/bash`, rather than `#!/usr/bin/env bash`.

It's a wrapper... and if I run `/nix/store/1vgw377741i15sq8z97shln7k62awwks-google-chrome-127.0.6533.88/share/google/chrome/chrome` the browser starts fine.

@DontEatOreo/@JohnRTitor could you take a look at why that's not being patched (anymore?)? (I can't get much more time on this today, but I could look next week)
