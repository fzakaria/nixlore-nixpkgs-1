From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] factorio_2 + factorio-space-age: init at 2.0.8
Date: Tue, 22 Oct 2024 14:16:08 +0000
Message-ID: <350379.c2429415277@nixpkgs.nixlore.dev>
In-Reply-To: <350379@nixpkgs.nixlore.dev>
References: <350379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350379#issuecomment-2429415277
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So we want to backport a major update which is explicitly breaking and recommend to start a new map to stable?

The pop-up that recommends that you start a new game when you're loading a save is only there if you switch from base Factorio to space age, which also means switching which package you're installing, so I think it's reasonable to at least backport the new package. (I just checked and disabling the three mods that Space Age adds is sufficient to disable the warning.)

The upgrade of base factorio from 1.1.107 to 2.0.7 is certainly bigger and more fraught than the average Factorio upgrade, but I'm not sure it's of a fundamentally different kind. A bunch of recipes and entities get replaced, some technologies get changed, and there are some balance changes, but it is at least intended that people are able to upgrade their saves.

*shrug* My guess is that this is what people will want (it's certainly what I will want), but I can see the argument the other way. Let me know if you want any of:
- a separate backport of base from 1.1.107 to 1.1.110
- a backport that attempts to just add the space-age package while leaving the base package on the 1.x series
