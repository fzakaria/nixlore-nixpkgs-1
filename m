From: "0xDubdub" <0xDubdub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The UI of Spotify doesn't work (it shows a black screen)
Date: Thu, 01 Feb 2024 21:44:01 +0000
Message-ID: <285629.c1922299932@nixpkgs.nixlore.dev>
In-Reply-To: <285629@nixpkgs.nixlore.dev>
References: <285629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285629#issuecomment-1922299932
X-GitHub-Login: 0xDubdub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a similar problem. Setting `NIXOS_OZONE_WL=1` restored the display, but ended up visually ruining the title bar in addition to being a blurry mess. 

Disabling fractional scaling fixed the blurriness, but it still felt like a bad workaround. 
`spotify --enable-features=UseOzonePlatform --ozone-platform=wayland --disable-features=WaylandFractionalScaleV1`

Ultimately just installing `xwayland` fixed the issue completely for me.
