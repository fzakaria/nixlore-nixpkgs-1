From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: can't mount multi-device FS by UUID
Date: Thu, 23 Nov 2023 22:36:15 +0000
Message-ID: <269401.c1824972538@nixpkgs.nixlore.dev>
In-Reply-To: <269401@nixpkgs.nixlore.dev>
References: <269401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269401#issuecomment-1824972538
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chayleaf bcachefs mount is really dumb it just creates the multi device string internally by looking up the UUIDs, this is specifically something with your system so it's hard for me to debug, guys here want to drop the initrd scripts and use systemd so I don't know how much energy I want to spend on an ad-hoc assemble script, and with the way you're talking it looks like it might be something else other than a race condition soon after boot too. Can you report it upstream? If you're any good with gdb maybe hook it up and see what's happening. If you're any good with rust remove the gag code and splatter around prints to see what's happening.
