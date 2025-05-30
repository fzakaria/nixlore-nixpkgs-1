From: "joegilkes" <joegilkes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus: can't open trash:///
Date: Fri, 30 May 2025 12:12:50 +0000
Message-ID: <412131.c2922228146@nixpkgs.nixlore.dev>
In-Reply-To: <412131@nixpkgs.nixlore.dev>
References: <412131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412131#issuecomment-2922228146
X-GitHub-Login: joegilkes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to hear it's also affecting you, but that's really interesting to know that this bug isn't limited to GNOME or GDM. I think this issue should probably be renamed since it's not really a Nautilus bug anymore - it seems we're dealing with the same problem and it's coming from a much lower level?

@generic-internet-user if you have a minute, would you mind collecting a dbus log during login like the ones I posted? It would be useful to know if you also have the same thing where GIO_EXTRA_MODULES is set correctly and then it gets changed. To collect logs during graphical login, I:

1. Reboot the affected machine to get a fresh environment (don't log in yet)
2. While at login screen, ssh into affected machine from another machine
3. Run `dbus-monitor > path/to/file.log`  over ssh to start log collection
4. While logging, login to graphical session on affected machine
5. Wait ~10s after login for everything to finish running, then Ctrl-C on the ssh'd machine to stop logging
