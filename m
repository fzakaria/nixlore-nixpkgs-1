From: "andrewbaxter" <andrewbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add support for custom menus in `iso-image.nix`
Date: Sun, 08 Sep 2024 23:49:28 +0000
Message-ID: <338738.c2336868790@nixpkgs.nixlore.dev>
In-Reply-To: <338738@nixpkgs.nixlore.dev>
References: <338738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338738#issuecomment-2336868790
X-GitHub-Login: andrewbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like this a lot too, but maybe for some background on my use case.

I create a lot of live usbs for various systems and while Nix already has a lot of image builders, AFAICT the only liveusb/cd functionality is the installer iso creator.  That works fine and isn't tightly coupled to actually creating an installer in any way except all the menu items/branding/etc refer to "NixOS Installer" or whatever.

In my case I had forked `iso-image.nix` with modifications, but yesterday I had a system that took 15m+ to boot when using my forked version (some outdated kernel command line flags?) so switched back.

That said, if I can expand the scope slightly, stuff like being able to change the default timeout (-> have no menu) and modify the image contents would be great.  Maybe a base iso/usb image builder could be created, and the installer could build upon that. (I'd also like to remove the nix store overlay from filesystems since I don't want a mutable install, however temporarily, but that's pretty minor).
