From: "ajuch" <ajuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mediathekview does not start correctly
Date: Fri, 28 Feb 2025 20:00:17 +0000
Message-ID: <346892.c2691448882@nixpkgs.nixlore.dev>
In-Reply-To: <346892@nixpkgs.nixlore.dev>
References: <346892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346892#issuecomment-2691448882
X-GitHub-Login: ajuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem. I googled and found the only google result:

https://forum.mediathekview.de/topic/5311/nightlies-auf-arm-macs-lauff%C3%A4hig-machen-portable-mode-mit-startdatei/3

To try it out, I copied the start script to my home dir and added the option from the thread:

`--add-exports javafx.base/com.sun.javafx.event=ALL-UNNAMED`

With this option, MediathekView starts

I found an old MV start script which exported this, but it seems it's not needed any more. Maybe it helps somebody (I think it was needed for wayland):

`export _JAVA_AWT_WM_NONREPARENTING=1`
