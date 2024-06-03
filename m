From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtile: install proper session .desktop files for both xorg and wayland
Date: Mon, 03 Jun 2024 12:46:29 +0000
Message-ID: <316239.c2145116221@nixpkgs.nixlore.dev>
In-Reply-To: <316239@nixpkgs.nixlore.dev>
References: <316239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316239#issuecomment-2145116221
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, my idea was to do something like this:
```nix
environment.etc."qtile/config.py".source = lib.optional (cfg.configFile != null) cfg.configFile;
```
This would create a link in `/etc/xdg/qtile/config.py` to the user's provided config (in the nix store).
