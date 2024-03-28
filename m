From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox "toast" desktop notifications don't draw properly
Date: Thu, 28 Mar 2024 08:49:14 +0000
Message-ID: <288236.c2024690789@nixpkgs.nixlore.dev>
In-Reply-To: <288236@nixpkgs.nixlore.dev>
References: <288236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288236#issuecomment-2024690789
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command works, it is just informing you nothing has taken ownership of the service name. This likely means, you do not have a notification server running, which makes sense, i3 is a window manager. Take a look [here](https://wiki.archlinux.org/title/Desktop_notifications) for options. You also might want to see if `notify-send` works, if it does not, then you probably do really lack a notification server.

That all said, Firefox does fall back to drawing its own notifications, but it might be getting tiled or drawn behind other windows. You could see if i3 has some configuration that lets you fix this. From a quick look at some i3 documentation, adding `for_window [window_role="alert"] floating enable` to your config should work.
