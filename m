From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: fix StartupWMClass/icon
Date: Fri, 17 Jan 2025 08:05:49 +0000
Message-ID: <373539.c2597652377@nixpkgs.nixlore.dev>
In-Reply-To: <373539@nixpkgs.nixlore.dev>
References: <373539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373539#issuecomment-2597652377
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So that should explain some things... but why isn't it using native wayland?

Now I noticed this startup message:

```
$ ./result/bin/jellyfinmediaplayer 
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
libpng warning: iCCP: known incorrect sRGB profile
```

And surely, running like this fixes the icon: `QT_QPA_PLATFORM=wayland ./result/bin/jellyfinmediaplayer`.

But why is it ignoring wayland to begin with?
