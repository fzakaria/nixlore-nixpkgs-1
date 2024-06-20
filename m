From: "Quaqqer" <Quaqqer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `smplayer` and `vlc` do not run under GNOME Wayland
Date: Thu, 20 Jun 2024 13:41:58 +0000
Message-ID: <313695.c2180739121@nixpkgs.nixlore.dev>
In-Reply-To: <313695@nixpkgs.nixlore.dev>
References: <313695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313695#issuecomment-2180739121
X-GitHub-Login: Quaqqer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue with x-windows not working under gnome in wayland. After hours of bisecting my config I found the culprit, [picom](https://github.com/yshui/picom). I suspect that the problem was that picom starts itself with a file in `/etc/xdg/autostart` which messes with how gnome handles xwayland. Maybe you have the same issue, or something similar?
