From: "cbeauhilton" <cbeauhilton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cursor: core dump on login attempt
Date: Sat, 16 Nov 2024 21:16:08 +0000
Message-ID: <356237.c2480812166@nixpkgs.nixlore.dev>
In-Reply-To: <356237@nixpkgs.nixlore.dev>
References: <356237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356237#issuecomment-2480812166
X-GitHub-Login: cbeauhilton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the issue, adding this comment in case anybody else runs into it - since I built the system initially with the default gnome DE and later switched to hyprland, the mime types for x-scheme-handler/http[s] were set to `org.gnome.Epiphany.desktop`. I had to reset these to Firefox and it worked without a hitch. Not a problem with either the `code-cursor` package nor electron. I didn't realize until I had been at this for (embarrassingly too long) that the gnome browser was also called Epiphany, so I went down the wrong rabbit hole.

Not sure why Epiphany core dumps on hyprland, and also don't care enough to find out since I have no plans on using it.

Thanks again, great work here.
