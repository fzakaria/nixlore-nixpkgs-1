From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xpadneo
Date: Sat, 21 Dec 2024 16:59:28 +0000
Message-ID: <366090.c2558174161@nixpkgs.nixlore.dev>
In-Reply-To: <366090@nixpkgs.nixlore.dev>
References: <366090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366090#issuecomment-2558174161
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the review.

this is what my kernel was set to in `configuration.nix`, 
```
 boot.kernelPackages = pkgs.linuxPackages_latest;
```
I was using the lastest kernel in hopes that the AMD GPU bootup random stall issue would be fixed by a later kernel but still no luck 12 months later. The last kernel that worked without stalling randomly with my new AMD GPU was about ~6.1 or so, which is too old for my system. Anyway, that is a whole other story...

I will change to 6_11 and test...

.... testing ...

and... I can confirm that changing to 
```
 boot.kernelPackages = pkgs.linuxPackages_6_11;
```
resulted in a successful complete system-wide build (including xpadneo).

Thanks for your help.
