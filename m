From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex-desktop: unset QT env variables that may cause crashing
Date: Wed, 04 Jun 2025 22:42:38 +0000
Message-ID: <404177.c2941817347@nixpkgs.nixlore.dev>
In-Reply-To: <404177@nixpkgs.nixlore.dev>
References: <404177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404177#issuecomment-2941817347
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

plex-desktop hasn't been working for me for years. Just found out that it's because my environment passes "breeze" as the QT style to plex-desktop. Probably because I set `qt.style` to "breeze" in my config. It just crashes, no stdout/stderr output, but it produces a log in `.local/share/plex/Logs/Plex.log`. There it states:
```
WARN - QApplication: invalid style override 'breeze' passed, ignoring it.
        Available styles: Windows, Fusion
```

With your patch, plex-desktop starts without issues. +1 from me.
Setting `QT_STYLE_OVERRIDE` to "fusion" also works for me.

If anyone wants to try:
```
NIXPKGS_ALLOW_UNFREE=1 nix run nixpkgs/1e1a3ccd2c27d4ae5c41fdda31044bd75b342647#plex-desktop --impure
```

If you tried to run plex-desktop a long time ago before, delete your `.local/share/plex`. plex-desktop refused to start with it's old state for me.
