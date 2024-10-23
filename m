From: "florian-sanders-cc" <florian-sanders-cc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth not working on latest nixos-unstable commit
Date: Wed, 23 Oct 2024 20:26:02 +0000
Message-ID: <346443.c2433370903@nixpkgs.nixlore.dev>
In-Reply-To: <346443@nixpkgs.nixlore.dev>
References: <346443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346443#issuecomment-2433370903
X-GitHub-Login: florian-sanders-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright so I've realized I didn't have to rebuild everything and that I could just build `bluez` in a flake and `nix develop`. 

Turns out it has nothing to do with any of the commits made to `bluez` (for my case, we may all have different issues of course).
However, as stated in the issue I linked within voidlinux + some others I found (https://bbs.archlinux.org/viewtopic.php?id=300398), it turns out the issue is related to the latest linux kernel.

Moving back to the LTS kernel fixed my issues :wink:. If you're on the latest, it may be worth a try to see if it fixes your issues too?

Edit: I've checked and generations that have issues with the bluetooth are all running on linux kernel `6.11.4`. Upgrading again to latest fixed my issue (`6.11.5`).
