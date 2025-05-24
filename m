From: "joshprk" <joshprk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Sat, 24 May 2025 20:38:05 +0000
Message-ID: <408387.c2907012254@nixpkgs.nixlore.dev>
In-Reply-To: <408387@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#issuecomment-2907012254
X-GitHub-Login: joshprk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I updated my system recently to the latest nixos-unstable as of time of writing and this merge seemed to break my boot setup. I did not have secureboot enabled, but from the diff closure before and after getting this patch, it seems that my Plymouth and initrd closures ended up becoming null set while sbctl was still downloaded despite disabling. I was able to recover once by going back to a nixpkgs without this patch and tried again but my rescue usb decided to die at this moment now. 

I'm unable to send logs right now because I do not have another PC to make a working recovery image, but I just wanted to note that I don't think this module is as safe as it was thought to be. 

It's a bit hard to give concise info because I'm relegated to github on phone but my repo at https://github.com/joshprk/flake head commit is the commit that broke while the commit before that was fine. I was on a Lenovo IdeaPad 5 Pro 16AHP9. To check for user error you can to to hosts/coffee/default.nix and nixos/kernel.nix. Maybe someone might be able to reproduce my situation in a vm
