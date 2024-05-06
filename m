From: "JuxGD" <JuxGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TETR.IO (PLUS) - "WebGL crashes" when showing tooltips
Date: Mon, 06 May 2024 22:57:45 +0000
Message-ID: <309293.c2097064581@nixpkgs.nixlore.dev>
In-Reply-To: <309293@nixpkgs.nixlore.dev>
References: <309293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309293#issuecomment-2097064581
X-GitHub-Login: JuxGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back
> > Done, `$HOME/.config/tetrio-desktop` got regenerated, I logged in again, no settings changed. The bug is still happening, but by running `tetrio` with `NIXOS_OZONE_WL=true`, it's SO laggy but no bug...
> > Will see if I can get Wayland in my Ubuntu VM and try there, and also try in Plasma X11 (I think I have it) later
> 
> Also interesting, I'm personally running intel igpu, Wayland KDE, Tetrio with Wayland electron, not having this issue or unbearable performance... in fact performance is better than v8.
> 
> Is there also anything relevant in terminal output?

Almost all the videos I put here have some terminal output, and at least one of them (don't remember if more) had internal console output.



> Interesting, perhaps this is some electron regression introduced in 29 and not fixed yet in 30. Should we drop back to 28 and report this upstream, either to Tetrio or Electron?
> 
> (Maybe it's good to try and reproduce this with some other app to check if it's truly an electron problem, or an issue with some setting tetrio uses.. maybe go into the Tetrio code and try and remove some flags they set to see if anything changes?)

Not sure how to do that last part

I tested `kuro` (random package i found using Electron 29). The default Microsoft To-Do UI uses custom tooltips, so I had to open some other page inside, like the privacy policy. There I found a normal tooltip and it didn't freeze or crash.

I'm pretty sure it's a WebGL/TETR.IO thing with Electron, NixOS and X11. Or something in my config. Just as a reminder, the bug also happens with [tetrio_flatpak](https://github.com/axtloss/tetrio_flatpak) (btw my update PR got merged so it downloads v9 by default now), so I don't think it's a problem with the package from the Nix repos. Could be wrong idk I'm new to NixOS y'all are more qualified than me lol
