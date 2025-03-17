From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 6.x: Hardware Acceleration fails on Wayland on Electron apps and Chromium browsers
Date: Mon, 17 Mar 2025 17:44:38 +0000
Message-ID: <382612.c2730375456@nixpkgs.nixlore.dev>
In-Reply-To: <382612@nixpkgs.nixlore.dev>
References: <382612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382612#issuecomment-2730375456
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can do that by making sure `NIXOS_OZONE_WL` isn't set anywhere in your environment. Setting `NIXOS_OZONE_WL=0` is insufficient as [the `:+` parameter expansion](https://github.com/NixOS/nixpkgs/blob/0f80da4f5e0dbe1f917f6f3643a262bae7dbb34e/pkgs/applications/networking/browsers/chromium/default.nix#L176) is a null-check and still triggers ([per bash manual](https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html).)

Thanks for noticing that, explains why I wasn't able to test that correctly earlier. That doesnt seem to be officially documented anywhere, and other docs like the Wiki mention specifically setting it to one. Maybe it would make sense for that to be changed to check for a 1.
