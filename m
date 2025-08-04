From: "Petrusion" <Petrusion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.05] Alt+Arrow suddenly changes TTY
Date: Mon, 04 Aug 2025 18:28:57 +0000
Message-ID: <422331.c3151912806@nixpkgs.nixlore.dev>
In-Reply-To: <422331@nixpkgs.nixlore.dev>
References: <422331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422331#issuecomment-3151912806
X-GitHub-Login: Petrusion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Just sharing this fix even though it doesn't help me. In case you're on X11 for some reason, and are willing to entirely disable switching TTYs, you can fix the problem like this:
services.xserver.config = ''
  Section "ServerFlags"
          Option "DontVTSwitch" "true"
  EndSection~~

I was wrong, on second glance the problem isn't present in X11 in the first place...
