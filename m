From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] code-cursor: 0.48.9 -> 0.49.6
Date: Sun, 04 May 2025 17:23:17 +0000
Message-ID: <401864.c2849325994@nixpkgs.nixlore.dev>
In-Reply-To: <401864@nixpkgs.nixlore.dev>
References: <401864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401864#issuecomment-2849325994
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sarahec @nephalemsec the X11 fix broke hidpi for me on wayland. I don't understand the fix, when the wayland display is defined you tell it to use X11 instead?

So run it with the `--ozone-platform=wayland` flag. Enough people had trouble with this launching with that flag and discovered the `--ozone-platform=x11` workaround that I accepted the x11 change.

> Also, why would cursor need different handling than vs code?

I suspect that when they implemented a custom window border (and breaking quite a few people's setups in the process) that they made a mistake.
