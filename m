From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Warp-taskbar crashes because GTK or does not find its files.
Date: Thu, 22 Aug 2024 06:32:52 +0000
Message-ID: <336280.c2303888524@nixpkgs.nixlore.dev>
In-Reply-To: <336280@nixpkgs.nixlore.dev>
References: <336280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336280#issuecomment-2303888524
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure about home-manager, but you can enable the user unit from your nixos configuration like this:

```
  systemd.packages = [ pkgs.cloudflare-warp ];
  systemd.user.services.warp-taskbar.wantedBy = [ "graphical.target" ];
```

^^ This might be a good candidate for inclusion in the warp module, @treyfortmuller ?

The other problems (not being able to open a browser/not getting the widget) seems like problems with your wm configuration and not cloudflare-warp. I've tested it to work in both gnome and hyprland.
