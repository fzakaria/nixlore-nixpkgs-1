From: "r3n3gad3p3arl" <r3n3gad3p3arl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam games fail to launch
Date: Fri, 29 Dec 2023 18:33:13 +0000
Message-ID: <276755.c1872266963@nixpkgs.nixlore.dev>
In-Reply-To: <276755@nixpkgs.nixlore.dev>
References: <276755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276755#issuecomment-1872266963
X-GitHub-Login: r3n3gad3p3arl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I seem to have fixed the issue.

Considering this is happening on Nvidia and AMD graphics, and that the error should be benign, I don't think this has to do with #273064.

When checking @shazow's logs against mine, we both get an error like this: `bwrap: Can't find source path /tmp/dbus-bQ7idoGt2b: No such file or directory`, indicating an issue with dbus.

I start Hyprland with the command `dbus-run-session Hyprland`. By omitting the first part and just launching with `Hyprland`, I am able to run all Steam games with no issue. This may break other applications (for example, the website links in Anime Game Launcher), but nothing major is affected for me.

I have no idea if this is a bug or my poor understanding of dbus, or if this affects full desktop environments like KDE.

Hope this helps others facing this problem!
