From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Sat, 02 Nov 2024 10:12:01 +0000
Message-ID: <351647.c2452943540@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-2452943540
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The Identity option in the Work area tab doesn't seem to put the screen identifier on each individual screen. It's just bunched up on the screen that the XP Pen app is on.

Seems like a Wayland issue. I'm not familiar with that, but my guess it xppen is running inside an Xwayland session, so the application doesn't see all your monitors but only the area it takes up on the screen.

> The Rotation labels seem to disappear when the window is focused:

Weird issue, I have no clue how something like that happens.

> The Work Area section isn't displaying the monitor layout (you can see that in the 2 screenshots above) but when clicking on Customize screen area option it does show the layout correctly:

Looks like another Wayland issue.

> qt.qpa.wayland: Wayland does not support QWindow::requestActivate()
> QPixmap::scaled: Pixmap is a null pixmap

Interesting, I'll look into this later.

If anyone has some suggestions about these (presumably) Wayland issues, please comment it. And reproduction attempts of these issues on X11 could also help.
