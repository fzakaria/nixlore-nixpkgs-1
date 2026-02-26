From: "sithlord48" <sithlord48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/services/deskflow
Date: Thu, 26 Feb 2026 20:53:43 +0000
Message-ID: <413345.c3969174297@nixpkgs.nixlore.dev>
In-Reply-To: <413345@nixpkgs.nixlore.dev>
References: <413345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413345#issuecomment-3969174297
X-GitHub-Login: sithlord48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

XDG portals are needed to work as a server or a client for wayland based machines. But we also do still support X11 if you are using an X11 session. We do not support running under xwayland.

For those on wayland I am not sure how that would work for a system service but there is also no code to block you from trying to run it as a system service to find out.  X11 users i guess could run as a system service but they would need to have all the configs pre setup.  We generally expect users to start the gui at login. But for a client i could see this being useful however my current solution for my linux client is to autologin my user. The user runs a tiny script of `deskflow & loginctl lock-session`. I don't know enough about the `home-manager` vs `whatever this repo is` to have input on that part.  I hope my ramblings have been helpful to this conversation.
