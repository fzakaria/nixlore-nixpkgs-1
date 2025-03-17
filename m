From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/iso-image: rEFInd is not shown
Date: Mon, 17 Mar 2025 08:29:16 +0000
Message-ID: <389050.c2728571065@nixpkgs.nixlore.dev>
In-Reply-To: <389050@nixpkgs.nixlore.dev>
References: <389050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389050#issuecomment-2728571065
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, we've long had a problem where grub won't chainload when it thinks of the boot drive as a CD. So in that case, our grub menu just disables rEFInd. https://github.com/NixOS/nixpkgs/blob/70df90174fd936ea5b425880a7f7cab7fcfdd665/nixos/modules/installer/cd-dvd/iso-image.nix#L410-L418

It seems some version of grub in the past year has started making itself believe the boot drive is a CD in more situations. I have absolutely no idea why. Rufus would get around this because, IIUC, Rufus basically just copies the files out of the ISO and puts it on a basic ESP, rather than trying to have a full el-torito style image like our ISO does.

> btw this is not a ventoy issue

btw, I would be *shocked* if a rEFInd entry from our ISO ever worked when using Ventoy. My understanding is that it basically re-interprets your ISO's grub menu, and there's no way it would be able to chainload a file *out of the ISO*.
