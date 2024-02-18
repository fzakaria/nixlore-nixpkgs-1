From: "leon-erd" <leon-erd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swayosd: New version isn't backwards compatible and doesn't work out of the box
Date: Sun, 18 Feb 2024 00:33:39 +0000
Message-ID: <280041.c1950639164@nixpkgs.nixlore.dev>
In-Reply-To: <280041@nixpkgs.nixlore.dev>
References: <280041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280041#issuecomment-1950639164
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BeathanEda @augustebaum I think getting `swayosd-libinput-backend` to work would be quite handy. I have found some related issues in the swayosd github. According to the maintainer one needs to run `meson setup` with `--prefix /usr` before building (see [https://github.com/ErikReider/SwayOSD/discussions/30](https://github.com/ErikReider/SwayOSD/discussions/30). However, I am not sure how to incorporate this in the mkDerivation as I am fairly new to nix.

Also for me the udev rules were not set and I had to manually run `sudo chgrp video /sys/class/backlight/intel_backlight/brightness` and `sudo chmod g+w /sys/class/backlight/intel_backlight/brightness` to get the brightness control working.
