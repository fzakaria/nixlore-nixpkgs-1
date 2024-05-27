From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osu-lazer-bin-2024.521.2 fails to launch; "No usable renderer was found!" error in logs
Date: Mon, 27 May 2024 20:42:20 +0000
Message-ID: <315127.c2134029351@nixpkgs.nixlore.dev>
In-Reply-To: <315127@nixpkgs.nixlore.dev>
References: <315127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315127#issuecomment-2134029351
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the bunch of info!

> Pop!_OS currently runs on X11, judging by what's in the Settings app under About...

Just to be sure, check if this say x11: `echo $XDG_SESSION_TYPE`.
Also seems like Pop!_OS does logs differently than other debian based distros and puts logs in your home folder, try  `grep glx  ~/.local/share/xorg/Xorg.0.log` or see their docs if this file doesn't exists either: https://support.system76.com/articles/log-files/.

Just to rule out that `glxinfo` says you don't have a graphics stuff *because* you installed it with Nix, can you try installing it from another source? Running `sudo apt install mesa-utils` should work, then check if `glxinfo` throws the same error message. (And to verify you're running it from the apt package and not the nix package, make sure `which glxinfo` doesn't point to a nix path.)

Also, what happens when you change the last line in your script to run osu! that is installed with Nix?

It's still surprising that the AppImage version starts.
