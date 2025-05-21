From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: always add efi entry if possible
Date: Wed, 21 May 2025 11:56:50 +0000
Message-ID: <408763.c2897675093@nixpkgs.nixlore.dev>
In-Reply-To: <408763@nixpkgs.nixlore.dev>
References: <408763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408763#issuecomment-2897675093
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, a thing I observed while testing https://github.com/NixOS/nixpkgs/pull/408387

NixOS rebuild seems to run efibootmgr command to add limine on top of the EFI vars every time `nixos-rebuild boot` is used?

That's problematic for me, as I use rEFInd (has a nicer interface) to launch either Windows Boot Manager or a Linux Boot Manager. 
Having Limine on top of it every time my system is rebuilt means I have to manually change the UEFI settings to put rEFInd back on top again.

I suppose I can just disable allow touching EFI variables option, but the thing is: systemd-boot/lanzaboote used to work just fine AFAIK with it on.
