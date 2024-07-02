From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wallpaper previously working via "services.xserver.desktopManager.wallpaper.mode" quit working after update.
Date: Tue, 02 Jul 2024 18:03:05 +0000
Message-ID: <323923.c2203984321@nixpkgs.nixlore.dev>
In-Reply-To: <323923@nixpkgs.nixlore.dev>
References: <323923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323923#issuecomment-2203984321
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I vaguely recall someone saying years ago that feh works by drawing in the X server root window. So if anything does that for whatever reason too, the background will be overwritten.

I would recommend preferring DE/WM-native way of setting wallpaper when available since if the above is true, feh is inherently unreliable.

I found this for Qtile: https://old.reddit.com/r/Ubuntu/comments/jv0v3d/comment/hj719oc/

**Edit:** Apparently, the issue was the opposite – some WMs were not resetting the root window so lightdm would get stuck unless overwritten: https://github.com/NixOS/nixpkgs/issues/86338
