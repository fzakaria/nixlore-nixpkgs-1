From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify window can't be resized/interacted with
Date: Sun, 07 Jan 2024 13:25:21 +0000
Message-ID: <269790.c1880059726@nixpkgs.nixlore.dev>
In-Reply-To: <269790@nixpkgs.nixlore.dev>
References: <269790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269790#issuecomment-1880059726
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added `"scale-monitor-framebuffer"` to the `org.gnome.mutter` `experimental-features`  dconf array. That enables fractional scaling support with GNOME 45 (which by default is off, because it is still experimental). This fixes the spotify issue for me and also causes VSCodium, element-desktop and the like to no longer be blurry for me. `--disable-features=WaylandFractionalScaleV1` as a launch parameter for electron apps should also fix the issue if you have an integer scaling factor and don't want to enable the experimental feature.
