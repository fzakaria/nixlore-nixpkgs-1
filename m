From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Thu, 03 Apr 2025 22:50:10 +0000
Message-ID: <287923.c2777162133@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2777162133
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 750 is an option too. But since we're basically creating a StateDirectory, I'd say we just adhere to the default StateDirectory permissions (755). Unless we have a reason to not follow the default.

wasnt aware of this convention until now, had assumed 750 or even just 700 wouldve been more common.
so yeah 755 sounds fine, only reason I could think to change it from that would be if qbittorrent does so on its own / they recomend having it be set to something else.

> I have been testing this for a couple of weeks now. The configuration system (ini) is usable and adequate. Only one note: I prefer using the format that's the same as at the config files, i.e. 'Namespace\\Key' = ... instead of doing the nesting Namespace = { Key = ... }. It works like a charm.

If that works fine and is how you like to use it, alls well.
but I wouldnt expect this use to be supported, atleast not by me, the intention with this option was always to be written nix first n only where ever possible.

> As there hasn't been any feedback on the types, I think it's safe to assume we don't need to set types for a small function that is part of this module. If I look at a module like nginx there are also functions without types defined e.g.: 

Ive always wanted that to be the case but recall being told otherwise right when I started looking into making this PR so was always worried, that and no one has come out to say it is or is not.
worrying abt that has clearly just been a delay though, probably as good a time as any now to start assuming its fine without it
