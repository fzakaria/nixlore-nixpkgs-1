From: "d3nwah" <d3nwah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relive: init at 1.0.4687
Date: Mon, 25 Nov 2024 09:41:31 +0000
Message-ID: <299343.c2497434004@nixpkgs.nixlore.dev>
In-Reply-To: <299343@nixpkgs.nixlore.dev>
References: <299343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299343#issuecomment-2497434004
X-GitHub-Login: d3nwah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see you work on `relive`. What's the 'intended' user experience on Linux? If a user has the files at this location: `/home/user/Games/oddworld/oddysee`, how will the desktop files be useful? I'm probably misunderstanding how they're used here.
> As a user on NixOS, how I'm using the package is basically this: `cd ~/Games/oddworld/oddysee && relive`

That is also how I run it, but running "relive" in the data folder directly is more of a "you already know how it works" way of doing it, and since it's unintuitive (like many engine reimplementations), helper scripts relive-ao and relive-ae were made for the two games to provide hassle-free/no-prior-knowledge-needed way of setting it up. It checks for the steamapps folder in case the game is there, if it's there it just sets it as default, and if not it asks the user to pick the folder manually (using zenity). I don't think there's a default GOG folder on Linux, so it doesn't auto check it.

> EDIT: Messing around with it now, I see the `relive-ao` script does some of this, it's just not nix-ified in this package to make it work properly on NixOS.

Yeah, it seems there's no zenity package on your machine. It's a dependency for relive, although it's only used for the launch scripts. If NixOS handles file selection some other way, feel free to edit the script for NixOS.
