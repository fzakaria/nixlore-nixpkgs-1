From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcmanfm-qt: `cannot open display` under wayland
Date: Mon, 12 Aug 2024 07:43:04 +0000
Message-ID: <333964.c2283299701@nixpkgs.nixlore.dev>
In-Reply-To: <333964@nixpkgs.nixlore.dev>
References: <333964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333964#issuecomment-2283299701
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without sudo i get the same behaviour as described in my initial post:
> 
> ```
> pcmanfm-qt                                                                                                                           
> 
> (pcmanfm-qt:8551): Gtk-WARNING **: 09:27:12.245: cannot open display: 0
> ```
> 
> I don't see any helpful flags for `pcmanfm-qt`, especially no --verbose one.
> 
> QT_QPA_PLATFORM is set to wayland. Even if i force it inline like `QT_QPA_PLATFORM=wayland pcmanfm-qt` it doesn't work.

the reason behind [this](https://github.com/NixOS/nixpkgs/issues/333964#issuecomment-2283281204) is not so clear for me, i think this is the way how NixOS work, and i know too little to understand it fully, but GUI software won't work under `sudo`.
i can't kinda find why `pcmanfm-qt` isn't work without `xwayland`, bc [this](https://github.com/lxqt/pcmanfm-qt/issues/1871). 

UPD:
rebuilt without `xwayland` on `Hyprland`, and everything seems fine.. idk
