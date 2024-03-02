From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outfox: init at 0.5.0-pre042
Date: Sat, 02 Mar 2024 18:53:04 +0000
Message-ID: <277255.c1974877683@nixpkgs.nixlore.dev>
In-Reply-To: <277255@nixpkgs.nixlore.dev>
References: <277255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277255#issuecomment-1974877683
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll look into the issue and see if I can figure out a fix.

Looks like this is a bug in OutFox Alpha 5. The game is trying to create settings files inside the program directory, which fails on NixOS, or even on other distros if you unpack the game as root. The latest Alpha 4 version does not have this issue.

I'll try to work with the developers to get this fixed for the next release, but in the meantime here's a workaround to get the game running:

1. Copy the game out of the Nix store
`cp -r $(dirname $(dirname $(realpath $(which OutFox)))) ~/OutFox`

2. Mark this copy as writable
`chmod -R +w ~/OutFox`

3. Launch the copied game
`~/OutFox/share/OutFox/OutFox`

4. Select a gamemode, then exit the game
5. Copy over the settings files into your user OutFox folder
`cp -r  ~/OutFox/share/OutFox/Save ~/.project-outfox/`
6. Cleanup the copied game folder, it is no longer needed
`rm -r ~/OutFox`

There still seem to be some issues with persisting settings, but the game works mostly fine otherwise. Scores are saved with no issues.
