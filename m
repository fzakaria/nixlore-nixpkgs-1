From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcmanfm-qt: no icons shown
Date: Wed, 08 May 2024 19:52:06 +0000
Message-ID: <306741.c2101317305@nixpkgs.nixlore.dev>
In-Reply-To: <306741@nixpkgs.nixlore.dev>
References: <306741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306741#issuecomment-2101317305
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the exact same problem. Launching it as usual results in no icons, but if I launch it indirectly (via qbittorrent -> right click -> show in folder) then it shows the icons.

I think some env variables (possibly related to `XDG_DATA_DIRS` are missing/incorrect), but I couldn't yet find the problem.

**EDIT**:  After looking at `strace` log I saw that `pcmanfm-qt` is looking for `png` icons but it seems that the icon theme installed in my `$HOME/.nix-profile` (I use home-manager) does not come with `png` files, just `svg`. Since this was working fine before (no changes in my configuration), I guessed that switching from qt5 to qt6 with version 2.0.0 changed what file formats are supported. Therefore, adding `svg` support again to `pcmanfm-qt` fixes the problem.
