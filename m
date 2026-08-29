From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nautilus: Add NixOS module and pass extensions thru wrapper
Date: Sat, 29 Aug 2026 22:01:42 +0000
Message-ID: <319535.c5465132879@nixpkgs.nixlore.dev>
In-Reply-To: <319535@nixpkgs.nixlore.dev>
References: <319535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319535#issuecomment-5465132879
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested `programs.nautilus.enable` from this branch on niri — wrapper + dbus wiring works great.

Outside GNOME `/share/thumbnailers` is empty, so PDF/image previews stay broken. `gnome.nix` only pulls `glycin/gst` when GNOME is enabled, and PDF needs `papers`/`evince`.

Would you consider a follow-up `programs.nautilus.thumbnailers.enable` (default true) pulling `glycin-thumbnailer` + `gst-thumbnailers` + `papers`? Keeps this PR minimal, makes standalone niri usable.

*Assisted-by: Muse Spark 1.2 via OpenCode*
