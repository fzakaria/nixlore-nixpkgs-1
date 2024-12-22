From: "jogrie" <jogrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.11 Plasma6 ISO is broken
Date: Sun, 22 Dec 2024 09:02:29 +0000
Message-ID: <363797.c2558384445@nixpkgs.nixlore.dev>
In-Reply-To: <363797@nixpkgs.nixlore.dev>
References: <363797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363797#issuecomment-2558384445
X-GitHub-Login: jogrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi together,
i have the same problem and i got it fixed.

Yesterday i tried to install NixOS with Plasma on a HP ProDesk 400 with an AMD Ryzen 3400G, but the ISO bootet only to the Blank screen with the blinking underscore.

So i decided to boot the Gnome Image which worked fine.

After the installation of NixOS with Plasma 6 i had the same again.
When Plasma should start i got redirectet to the shell Login screen (STRG + ALT + F1)
Switching to the graphical session (STRG + ALT + F2) showed only the blinking underscore.

after a few tries i found the solution.

i made the following change in the nixos configuration
old
services.displayManager.sddm.enable = true;
new
services.displayManager.sddm.wayland.enable = true;

tldr:
setting up sddm for wayland fixed the problem.
services.displayManager.sddm.wayland.enable = true;
