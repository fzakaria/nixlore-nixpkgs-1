From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system-path: add overrides
Date: Fri, 20 Jun 2025 08:54:15 +0000
Message-ID: <415090.c2990333278@nixpkgs.nixlore.dev>
In-Reply-To: <415090@nixpkgs.nixlore.dev>
References: <415090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415090#issuecomment-2990333278
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't follow. I explained why I thought the collision occurred. I came to the conclusion that due to the current state, xz had the lower priority of 8 while rpi-imager had a higher priority of 5 and since the ${pkg}/bin/xz path collided, the higher priority of rpi-imager was used to link sw/bin/xz to ${pkgs.rpi-imager}/bin/xz instead of ${pkgs.xz}/bin/xz.

My point is, the fact that `rpi-imager` has `bin/xz` in the first place sounds like a bug.
You were mentioning that this is just a single example amongst multiple issues. So I'm curious if all the other issues you faced could be classified as bug either.

If that's the case, I'd argue that this is the wrong knob, but instead we should establish explicit rules to not do this (unless they already exist and I just failed to find them) and fix the packages instead.

> I agree. But IMHO, the packages in requiredPackages should have a higher priority and their output paths should not be overridden by any other packages.

Agreed, that's what you should use `hiPrio` for.
But then again, you still have `requiredPriorityOffset = 3` by default which means that this isn't fixed, but people can fix it themselves easier, but with knowledge about package priorities required.

I'm not sure about what a sensible migration path would be, but I think I agree with @k900 here on how to fix this, i.e. by changing the `requiredPackages`-priority.
