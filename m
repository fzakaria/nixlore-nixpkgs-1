From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Sun, 11 Feb 2024 17:01:56 +0000
Message-ID: <288072.c1937809468@nixpkgs.nixlore.dev>
In-Reply-To: <288072@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#issuecomment-1937809468
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appreciate what you have done here, however the 86box roms repository is unfree. I'm sure some PC BIOS ROMs were redistributable to some degree, but they are still considered unfree as they're not available under an open source license.

If you just want decent usability, I've found cloning the ROMs into the home directory, under `~/.local/share/86Box/`, is a good solution. Then the package works without needing to do anything strange.

I'm not sure what the best course of action is here. If it would be acceptable, maybe an input to the derivation could specify whether or not ROMs should be fetched and included, and also make sure the license is marked unfree, and then this could be set up to a new `_86Box-with-roms` package entry. That said, I would not feel confident that this is the right way to go, and it might need more discussion.

> Fix problem about QT complaining a version conflict

This on the other hand is interesting. I assume this happens when `QT_PLUGIN_PATH` is set in the environment that 86Box is ran and the plugins are incompatible. Do you have a way I could reproduce this? If this is something that can be easily reproduced and this fix works, it seems like getting that fix in would be worth it regardless of the roms situation.
