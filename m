From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opennox{,-hd,-server}: init at 1.9.0-alpha13
Date: Mon, 04 Nov 2024 06:18:30 +0000
Message-ID: <353088.c2453900114@nixpkgs.nixlore.dev>
In-Reply-To: <353088@nixpkgs.nixlore.dev>
References: <353088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353088#issuecomment-2453900114
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> When running from the desktop icon, the logs fail to write since the working dir is read only (at least with home manager) and if run on cmd they fill the current directory, so set the log directory.
> 
> 
> 
> opennox.yml also is generated in the working directory via command line or $HOME via home manger, so just creating and changing into the config directory keeps it in one spot.
> 
> 
> 
> The path to Nox can be set in opennox.yml, or symlink `$HOME/Nox` or `~/.local/share/Nox` and it will find it without touching the config. there's a few other places it scans as well. However the wrapper breaks running the binary via cmd in your install directory so you'd need to run ``opennox -data /your/full/path``


This is all known ~~and documented in the longDescription 🥴 (proof that nobody reads the longDescription honestly)~~ actually no I deleted it at some point oops

It is not ideal but the upstream PR to use XDG paths hasn't been merged either, so... I couldn't do it like dxx-rebirth/Descent 1&2 either and just have another derivation with the game data since the game data path for some reason also stores the save files which means it has to be writable :(
