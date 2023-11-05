From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: 530.41.03 -> 545.29.02
Date: Sun, 05 Nov 2023 19:46:39 +0000
Message-ID: <264614.c1793828264@nixpkgs.nixlore.dev>
In-Reply-To: <264614@nixpkgs.nixlore.dev>
References: <264614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264614#issuecomment-1793828264
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got one worse for you, if I switch to 545, GDM fails to start. 
```
-- Boot 4c9cf12c8dab46048bba1e1ee4dc4011 --
Nov 05 14:35:36 uGamingPC systemd[1]: Starting X11 Server...
Nov 05 14:35:36 uGamingPC systemd[1]: Started X11 Server.
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: GdmDisplay: Session never registered, failing
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: Child process -1748 was already dead.
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: GdmDisplay: Session never registered, failing
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: Child process -1748 was already dead.
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: GdmDisplay: Session never registered, failing
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: Child process -1785 was already dead.
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: GdmDisplay: Session never registered, failing
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: Child process -1785 was already dead.
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: GdmDisplay: Session never registered, failing
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: Child process -1792 was already dead.
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: GdmDisplay: Session never registered, failing
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: Child process -1792 was already dead.
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: GdmDisplay: Session never registered, failing
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: Child process -1800 was already dead.
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: GdmDisplay: Session never registered, failing
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: Child process -1800 was already dead.
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: GdmDisplay: Session never registered, failing
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: Child process -1807 was already dead.
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: GdmDisplay: Session never registered, failing
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: Child process -1807 was already dead.
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: GdmDisplay: Session never registered, failing
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: GdmLocalDisplayFactory: maximum number of X display failures reached: check X server log for errors
Nov 05 14:35:37 uGamingPC gdm[1716]: Gdm: Child process -1814 was already dead.
Nov 05 14:36:04 uGamingPC gdm[1716]: Gdm: GdmDisplay: Session never registered, failing
Nov 05 14:36:04 uGamingPC gdm[1716]: Gdm: GdmLocalDisplayFactory: maximum number of X display failures reached: check X server log for errors
Nov 05 14:36:04 uGamingPC gdm[1716]: Gdm: Child process -1880 was already dead.
Nov 05 14:36:24 uGamingPC gdm[1716]: Gdm: GdmDisplay: Session never registered, failing
Nov 05 14:36:24 uGamingPC gdm[1716]: Gdm: GdmLocalDisplayFactory: maximum number of X display failures reached: check X server log for errors
Nov 05 14:36:24 uGamingPC gdm[1716]: Gdm: Child process -2030 was already dead.
Nov 05 14:36:56 uGamingPC gdm[1716]: Gdm: GdmDisplay: Session never registered, failing
Nov 05 14:36:56 uGamingPC gdm[1716]: Gdm: GdmLocalDisplayFactory: maximum number of X display failures reached: check X server log for errors
Nov 05 14:36:56 uGamingPC gdm[1716]: Gdm: Child process -2081 was already dead.
Nov 05 14:40:18 uGamingPC systemd[1]: Stopping X11 Server...
Nov 05 14:40:18 uGamingPC systemd[1]: display-manager.service: Deactivated successfully.
Nov 05 14:40:18 uGamingPC systemd[1]: Stopped X11 Server.
Nov 05 14:40:18 uGamingPC systemd[1]: display-manager.service: Consumed 102ms CPU time, read 3.4M from disk, written 0B to disk, no IP traffic.
```
Switching back to production, everything works again. Config can be seen [Here](https://gitea.krutonium.ca/Krutonium/NixOS)
