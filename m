From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blivet-gui: not opening
Date: Tue, 17 Jun 2025 17:12:46 +0000
Message-ID: <416549.c2981162644@nixpkgs.nixlore.dev>
In-Reply-To: <416549@nixpkgs.nixlore.dev>
References: <416549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416549#issuecomment-2981162644
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Can confirm a few files, including `blivet-gui.desktop`, still have `/usr/bin/<something>` hardcoded.

This should be an easy fix. I might get around to make a PR for this later.

> * Cannot reproduce the failure on launch on non-NixOS GNOME with LVM installed.

The failure on launch is trickier. I can reproduce the issue on NixOS. From what I can tell, there is no LVM D-Bus service because the `lvm2` package doesn't configure building it (there would be `--enable-dbus-service` for that).

However, this makes me wonder, was this application never tested on NixOS?
