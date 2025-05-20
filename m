From: "dantefromhell" <dantefromhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/Plasma6 Screenshare Portal is not avalible on KDE for wayland (and other applications)
Date: Tue, 20 May 2025 01:52:04 +0000
Message-ID: <407809.c2892673308@nixpkgs.nixlore.dev>
In-Reply-To: <407809@nixpkgs.nixlore.dev>
References: <407809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407809#issuecomment-2892673308
X-GitHub-Login: dantefromhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[UPDATE] Config error on my end.

<s>
I'm seeing the same issue when trying to screenshare using Zoom, Brave or Vivaldi.

Starting vivaldi from the cli I can see the following log line:
```
[3579700:3579700:0520/014142.557629:ERROR:screen_capture_portal_interface.cc(48)] Failed to request session: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.ScreenCast” on object at path /org/freedesktop/portal/desktop
```
Looking at the output of `nix run nixpkgs#door-knocker` the `Screen Cast` portal is not available.

Manually starting all xdg related services in `ls -l /etc/systemd/user | grep -i xdg` changes nothing.

FYI This issue might not only be affecting KDE, I've been unsuccessfully trying to debug this on niri for a while now.</s>
