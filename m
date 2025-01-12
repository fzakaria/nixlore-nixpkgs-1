From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.streamLayeredImage containers can't runt nix-friendly `#!/usr/bin/env bash` script
Date: Sun, 12 Jan 2025 10:45:53 +0000
Message-ID: <373143.c2585682269@nixpkgs.nixlore.dev>
In-Reply-To: <373143@nixpkgs.nixlore.dev>
References: <373143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373143#issuecomment-2585682269
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I see now this would be more complex than I initially thought. `symlinkJoin` links all paths' `/bin` and other dirs directly to `$out` which means we would need to override the function somehow for docker purposes to link to `$out/usr` instead. I think this is feasible as most of the directories should be linked to `/usr` anyway (like `/share`) if we want to follow FHS (which is I believe partially the point of doing the symlinks in images in the first place).

If this assumption is correct however, I don't understand what causes #129007, unless `lndir` itself nukes the existing `/bin` symlink.
