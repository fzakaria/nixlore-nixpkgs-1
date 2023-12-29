From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: 2023-09 -> 2023-12
Date: Fri, 29 Dec 2023 17:53:10 +0000
Message-ID: <277241.c1872246034@nixpkgs.nixlore.dev>
In-Reply-To: <277241@nixpkgs.nixlore.dev>
References: <277241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277241#issuecomment-1872246034
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dsl` variant launches fine under my Wayland compositor of choice on x86_64-linux. On X11 Pantheon all variants fail spectacularly, I think just like they did the last time I tried to check `eclipses.*` on this system?

1. Window decorations disappear, all workspaces are merged into one, nightmode deactivates
2. A second or so later, everything returns to normal (except nightmode, which stays broken)
3. No window is being shown for eclipse, even though terminal output indicates that it's still running
4. Ctrl+C & attempting to launch it again crashes the whole session for good

For your issue, maybe it's picking up some config from another eclipse version that's causing issues with it? You could try overriding `HOME` or whatever it uses to find the user's eclipse configurations and check if that fixes your issue.

I'll give it a try on aarch64-linux tonight.
