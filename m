From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urbackup-server: init at 2.5.33; nixos/urbackup: init module
Date: Sat, 18 Jan 2025 20:31:39 +0000
Message-ID: <374743.c2599867142@nixpkgs.nixlore.dev>
In-Reply-To: <374743@nixpkgs.nixlore.dev>
References: <374743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374743#issuecomment-2599867142
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can this service not run with a dynamic user and the right capabilities, to avoid needing to allocate static IDs? See also the comment on top of ids.nix
> 
> Apologies for missing that note on ids.nix.
> I Removed the static ids from the service and ids.nix.
> 
> ~~I did attempt to use `DynamicUser` to avoid a user all together but i believe the service requires a user name matching the one in the config (urbackup as a fallback if not specified).~~
> 
> Edit: It's possible to use `DynamicUser` but that would block the wrapper from running `urbackupsrv` for commands like `defrag-database` and `repair-database`

What do they need that's preventing them from working? Maybe there's a way.
