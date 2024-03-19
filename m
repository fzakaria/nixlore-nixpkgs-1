From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: add support for kwin_wayland
Date: Tue, 19 Mar 2024 19:21:39 +0000
Message-ID: <295839.c2007952230@nixpkgs.nixlore.dev>
In-Reply-To: <295839@nixpkgs.nixlore.dev>
References: <295839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295839#issuecomment-2007952230
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using kwin in SDDM fixes #294260 for me, so I'd say it should be the default when plasma is used.

Also it might be a breeze theme issue but at least for me I need to set both `CursorTheme` and `CursorSize` otherwise I can't see the cursor at all.
```nix
services.xserver.displayManager.sddm = {
  ...

  settings = {
    Theme = {
      # Both of these are nessecary otherwise the cursor isn't shown at all
      CursorTheme = "breeze_cursors";
      CursorSize = 24;
    };
  };
};
```
