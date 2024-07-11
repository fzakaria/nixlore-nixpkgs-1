From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg.xkeyboardconfig: altwin:swap_ralt_rwin option not built or working
Date: Thu, 11 Jul 2024 14:22:23 +0000
Message-ID: <326154.c2223073341@nixpkgs.nixlore.dev>
In-Reply-To: <326154@nixpkgs.nixlore.dev>
References: <326154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326154#issuecomment-2223073341
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, thanks for finding that! I wasn't able to locate the discussion due to their old bug tracker being down yesterday. I [inquired upstream](https://gitlab.freedesktop.org/xkeyboard-config/xkeyboard-config/-/issues/474) and was told "MR welcome", so I gather that they would now accept this option, even if it adds further options.

I also looked more at how people are successfully using the symbol today and found that they're all doing it via Gnome, which must be compiling its own xkb descriptions using the symbols rather than depending on rules. Unfortunately that probably means there's no easily-incorporable pre-existing patch that adds this rule.

Personally for now, I've fixed this with qmk on one system. I probably won't pursue software configuration in NixOS further right now since I'm not running it on any systems with unmodifiable keyboard firmware. I'm going to close this in favor of the upstream bug. Now to figure out how to build xkeyboard-config from a local git repo, on NixOS... hopefully the current upstream is compatible so I can properly test it.
