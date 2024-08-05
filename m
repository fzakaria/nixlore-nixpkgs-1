From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: goxlr-utility desktop entry starts daemon instead of opening utility
Date: Mon, 05 Aug 2024 18:52:41 +0000
Message-ID: <331319.c2269701743@nixpkgs.nixlore.dev>
In-Reply-To: <331319@nixpkgs.nixlore.dev>
References: <331319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331319#issuecomment-2269701743
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Different-Name looked into this and now I remember why I changed this when I created the package.

The reason was this https://github.com/NixOS/nixpkgs/blob/50d494e5a4370394af0e09db2a2e864f146ff3b6/pkgs/build-support/make-startupitem/default.nix#L17-L35

With the original .desktop file it opened default browser with the goxlr interface automatically after each boot. Looking at it now it seems that `goxlr-utility` creates the autostart item in code here: https://github.com/GoXLR-on-Linux/goxlr-utility/blob/9753ce92c08170519216e15d851236e76d8f7dc8/daemon/src/platform/linux/autostart.rs#L36-L59 

Anyways, that's the reasoning why I originally changed it. Should be somewhat simple to fix. I'll think about what would be the cleanest way a bit and add a fix once I'm done.
