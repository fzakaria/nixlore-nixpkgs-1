From: "gerpiet" <gerpiet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The UI of Spotify doesn't work (it shows a black screen)
Date: Fri, 02 Feb 2024 21:34:11 +0000
Message-ID: <285629.c1924731692@nixpkgs.nixlore.dev>
In-Reply-To: <285629@nixpkgs.nixlore.dev>
References: <285629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285629#issuecomment-1924731692
X-GitHub-Login: gerpiet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reply!

In my case, just setting `NIXOS_OZONE_WL=1` didn't cause any blurriness, just the title bar changed indeed, but as far as I know that's the normal state of Wayland windowing on Gnome atm.

Installing xwayland for my user didn't work though.

Running spotify from the terminal like so `spotify --enable-features=UseOzonePlatform --ozone-platform=wayland` indeed is a bit cumbersome. To get around this I first tried setting `environment.sessionVariables.NIXOS_OZONE_WL = "1";` and that worked for Spotify, but that didn't play nice with Obsidian.

 So I found a workaround based on [this](https://nixos.wiki/wiki/Nix_Cookbook#Wrapping_packages) wiki article: add `(writeShellScriptBin "spotify" ''exec ${spotify}/bin/spotify --enable-features=UseOzonePlatform --ozone-platform=wayland'')` above the `spotify` entry in the listing of your packages.

I am by no means a Nix hacker so I don't know if this is recommended or not, but everything works fine now.

Also here is my ping to the maintainers: @edolstra @ftrvxmtrx  @sheenobu @timokau @Ma27
