From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xdg-desktop-portal.service` started without required environment variables on login
Date: Sun, 07 Jan 2024 23:11:54 +0000
Message-ID: <279434.c1880209513@nixpkgs.nixlore.dev>
In-Reply-To: <279434@nixpkgs.nixlore.dev>
References: <279434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279434#issuecomment-1880209513
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... Sorry and thanks for pointing that out. I somehow missed that `3` in the source of `xdg-open`. Makes sense that you'd have to specify that as the target fd in the bash redirection. With that opening a text file now works.

With that help I've just discovered what my actual issue is: `xdg-desktop-portal.service` seems to get started without the right environment variables set. After a fresh boot I get `Error: no DISPLAY environment variable specified` by firefox in the logs of the service, when trying to open a html file. Restarting the service from a terminal emulator with `systemctl --user restart xdg-desktop-portal.service` seems to fix the issue. I have the portal enabled with `xdg.portal.enable` and `xdg.portal.xdgOpenUsePortal` set.

https://github.com/NixOS/nixpkgs/issues/189851 is also environment variable related, but as far as I could tell, mostly focused on `PATH`? I'll rename this issue to match what I described above and will see if I can find a way to fix the environment variable issue I'm likely having.
