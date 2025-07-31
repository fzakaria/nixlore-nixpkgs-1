From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Thu, 31 Jul 2025 01:42:17 +0000
Message-ID: <313013.c3138303073@nixpkgs.nixlore.dev>
In-Reply-To: <313013@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#issuecomment-3138303073
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not exactly sure where to put this but it seems on current `nixos-unstable` (system config) the game crashes on startup with this message.
```sh
> NIXPKGS_ALLOW_UNFREE=1 nix run 'github:qubitnano/nixpkgs?ref=pr/recomp#zelda64recomp' --impure
Failed to preload executable!
SDL Video Driver: x11
Failed to create window: Invalid window
Exiting with exit status '1'. Function exit_error, at file /build/source/src/main/main.cpp:59
```
I did a bisect and found that something in #425387 is responsible for the issue. I think something baked into the system environment or whatever is at fault and not updated derivations that `zelda64recomp` depends on as the same `nix run` command I gave before works when run on a NixOS system config built with 7379d27cddb8 but not on 17f6bd177404d6d43017595c5264756764444ab8 after the merge.
```
17f6bd177404d6d43017595c5264756764444ab8 is the first bad commit
commit 17f6bd177404d6d43017595c5264756764444ab8
Merge: 7379d27cddb8 2b1faa457957
Author: Vladimír Čunát <v@cunat.cz>
Date:   Sat Jul 26 18:59:46 2025 +0200

    staging-next 2025-07-15 (#425387)
```
I'm not sure what commit in the merge exactly is causing the problem or if this should be a separate issue so hopefully someone can help me out with this one. The only application I've been able to reproduce this problem with so far is recomp.
