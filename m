From: "muggenhor" <muggenhor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Plasma freezes after entering password on NixOS 24.11
Date: Sun, 22 Dec 2024 11:23:51 +0000
Message-ID: <360678.c2558421828@nixpkgs.nixlore.dev>
In-Reply-To: <360678@nixpkgs.nixlore.dev>
References: <360678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360678#issuecomment-2558421828
X-GitHub-Login: muggenhor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem. Then found this workaround https://github.com/NixOS/nixpkgs/issues/363797#issuecomment-2558384445 and gave it a try:
```nix
services.displayManager.sddm.wayland.enable = true;
```

Plasma now starts up for me after hitting return/enter when the password is entered.

Without this option `systemctl status display-manager.service` listed two processes with `X` being one of them. Now it doesn't list `X` anymore. I guess something about X + SDDM is broken since 24.11?
