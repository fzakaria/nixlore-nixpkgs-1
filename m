From: "xinyifly" <xinyifly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waybar not displayed in Sway after upgraded to 23.11
Date: Tue, 12 Mar 2024 16:10:34 +0000
Message-ID: <278004.c1992026419@nixpkgs.nixlore.dev>
In-Reply-To: <278004@nixpkgs.nixlore.dev>
References: <278004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278004#issuecomment-1992026419
X-GitHub-Login: xinyifly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa Thank you for your clue of race condition, which inspired me checked failed systemd user units, I found that `systemctl --user status xdg-desktop-portal-wlr.service` is complaining:

```
Mar 12 23:57:13 t8 systemd[2511]: Starting Portal service (wlroots implementation)...
Mar 12 23:57:13 t8 xdg-desktop-portal-wlr[25131]: 2024/03/12 23:57:13 [ERROR] - pipewire: couldn't connect to context
Mar 12 23:57:13 t8 xdg-desktop-portal-wlr[25131]: 2024/03/12 23:57:13 [ERROR] - xdpw: failed to initialize screencast
Mar 12 23:57:13 t8 xdg-desktop-portal-wlr[25131]: 'impl->enter_count > 0' failed at ../spa/plugins/support/loop.c:362 loop_leave()
```

And finally found adding `services.pipewire.enable = true;` to `configuration.nix` solved this issue.
