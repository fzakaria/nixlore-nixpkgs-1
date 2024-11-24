From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relive: init at 1.0.4687
Date: Sun, 24 Nov 2024 22:13:13 +0000
Message-ID: <299343.c2496263674@nixpkgs.nixlore.dev>
In-Reply-To: <299343@nixpkgs.nixlore.dev>
References: <299343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299343#issuecomment-2496263674
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running `relive` from the game folder as cwd should work too, the binary doesn't necessarily need to move places/be in the same folder as the data

Yeah, I did eventually figure that out in testing this package. I notice in upstream there are .desktop files to use, so this package could definitely be modified to use those and swap them out for a location not in the read-only Nix store and do something that @pbsds suggested.

I see you work on `relive`. What's the 'intended' user experience on Linux? If a user has the files at this location: `/home/user/Games/oddworld/oddysee`, how will the desktop files be useful? I'm probably misunderstanding how they're used here.

Just tried the AUR package in Distrobox and it prompted with a Zenity pop-up, which the nix package does not do. It doesn't prompt me to actually choose the directory, though. I'm probably screwing something up there.

![image](https://github.com/user-attachments/assets/de99cfda-0f72-4bef-9df6-fb64ec3313a4)

<del>I think `relive` should follow projects like `gzdoom`, `openrct2`, `rigel-engine`, etc, when asking for the game files. Have a config that searches common directories through order of precedence, and if not found, Zenity/whatever pop-up to ask the user, which is then appended to the config.</del>

As a user on NixOS, how I'm using the package is basically this: `cd ~/Games/oddworld/oddysee && relive`

EDIT: Messing around with it now, I see the `relive-ao` script does some of this, it's just not nix-ified in this package to make it work properly on NixOS.
