From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg crashes at startup, starting graphical session impossible
Date: Wed, 06 Nov 2024 22:15:56 +0000
Message-ID: <352328.c2460901705@nixpkgs.nixlore.dev>
In-Reply-To: <352328@nixpkgs.nixlore.dev>
References: <352328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352328#issuecomment-2460901705
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when I comment out `hardware.graphics.extraPackages = [ pkgs.mesa.drivers ];`,

That is redundant because mesa is in the global graphics driver packages path by default. Doing this shouldn't break anything which is why I suspected you might be mixing nixpkgs revisions because adding a different version of Mesa here would indeed break things.

What actually must have helped for that person in the other thread was not running blender from a nix-shell that likely used a different revision to their mesa. I'll state again that mixing Nixpkgs revisions is not supported and will likely *not* work, especially not for graphics-related things. It's like doing a partial upgrade in Arch terms.

> somehow the option ` Option "DRI" "crocus"` would need to be configured

It shouldn't. The default `modesetting` *should* work just fine but I don't know about these legacy drivers. Anyhow, the proper way to do this would be to set `services.xserver.videoDrivers = [ "drivername" ];`. There doesn't appear to be an xf86video driver for crocus though, so I'm not entirely sure which one you should set. I'd start with `intel` but perhaps it's actually intended to be used with modesetting?

cc @K900
