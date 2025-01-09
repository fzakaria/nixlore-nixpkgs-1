From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: limo: certain icons are missing
Date: Thu, 09 Jan 2025 01:03:43 +0000
Message-ID: <365287.c2578987564@nixpkgs.nixlore.dev>
In-Reply-To: <365287@nixpkgs.nixlore.dev>
References: <365287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365287#issuecomment-2578987564
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the info.

Playing around a little I seems I _don't_ need `QT_QPA_PLATFORMTHEM` set, but I do need to change my default icon theme in gnome-tweaks or home-manager.

- When `hicolor` or `adwaita` are selected, many icons are missing.
- When `breeze` or `papirus` are enabled, all icons seem to show up.

So I guess this means two things:
1. icon fallthrough isn't working
2. some required icons are not present in hicolor/adwaita

I'm not really sure what to _do_ with that information, but hopefully it helps someone to debug this issue further :crossed_fingers: 

---

Also

> that environment variable definitely shouldn't be unset normally, unless you're using a do-it-yourself WM like Sway

I'm not doing anything fancy. I've got a pretty standard gnome desktop, configured by nixos and hm modules.
