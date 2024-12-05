From: "LoipesMas" <LoipesMas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Plasma freezes after entering password on NixOS 24.11
Date: Thu, 05 Dec 2024 09:51:47 +0000
Message-ID: <360678.c2519796498@nixpkgs.nixlore.dev>
In-Reply-To: <360678@nixpkgs.nixlore.dev>
References: <360678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360678#issuecomment-2519796498
X-GitHub-Login: LoipesMas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have this issue. 

> I think this KDE Wallet behaviour is what is causing the graphical login freeze.

I don't think that's the case. I tried removing the kwallet password (which disables the popup), as well as disabled the kwallet (in `~/.config/kwalletrc`), none of it helped. And I also don't see any kwin processes during the freeze, so it seems like it freezes before even attempting to launch plasma? Or maybe plasma launches and immediately crashes or something and leaves sddm hanging.

I tried using `lightdm` (with GTK greeter) and it also doesn't work. After some time (or some clicking around?) it shows an error "Failed to start session" (or something similar) and lets you try again.
(Although I'm not sure if lightdm *used* to work with plasma, haven't tried it before)
