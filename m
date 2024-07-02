From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plex-desktop: init at 1.96.0
Date: Tue, 02 Jul 2024 21:55:45 +0000
Message-ID: <323397.c2204519050@nixpkgs.nixlore.dev>
In-Reply-To: <323397@nixpkgs.nixlore.dev>
References: <323397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323397#issuecomment-2204519050
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Redhawk18 Thanks! A couple parts that seem to be broken:

- Downloads
- Rentals
- ~DRM content~

There's a sqlite error on launch which could be related. It's correctly writing to `~/.cache` and `~/.local/share/plex` and the only database I can see (com.plexapp.plugins.library.db) is writable so I haven't figured out what needs to be moved out the nix store.

Login, personal server content, live tv, and some of their ad-supported content all works. It's good enough that I'd be fine with merging this as-is and working out the other issues down the road. Let me know what you think.

Edit:

Actually, DRM content just needs `$HOME/.cache/plex` to exist in order for Widevine to download. `PLEX_CACHE_DIR` is being set correctly but not created. I've thrown `mkdir -p $HOME/.cache/plex` in the start script to solve this.
