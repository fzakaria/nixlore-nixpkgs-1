From: "sg2002" <sg2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: efivar
Date: Sun, 30 Mar 2025 12:31:50 +0000
Message-ID: <388309.c2764539940@nixpkgs.nixlore.dev>
In-Reply-To: <388309@nixpkgs.nixlore.dev>
References: <388309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388309#issuecomment-2764539940
X-GitHub-Login: sg2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're probably building kde, right? This is because since 24.11 kinfocenter now depends on fwupd-> efibootmgr -> efivar. You can just cut out [this on plasma 5](https://github.com/NixOS/nixpkgs/blob/17131e580f3674194fe77b0ba86436afed1bc86f/pkgs/desktops/plasma-5/kinfocenter/default.nix#L26). I've tested and that worked.

Note that plasma 6 you have to [touch the main kinfocenter package](https://github.com/NixOS/nixpkgs/blob/b134951a4c9f3c995fd7be05f3243f8ecd65d798/pkgs/kde/plasma/kinfocenter/default.nix#L13). Haven't tested that one personally.

Looking through the repo, some other desktops like pantheon and gnome may also now depend on fwupd. But also I know that xfce works without it.

Anyway, is there ever a valid use case for fwupd on armv7l or i686? Probably worth to cut it out completely for those platforms, at least until there's a fix upstream.
