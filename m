From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fjordlauncher: init at 8.3.1
Date: Mon, 20 May 2024 03:54:50 +0000
Message-ID: <313011.c2119613542@nixpkgs.nixlore.dev>
In-Reply-To: <313011@nixpkgs.nixlore.dev>
References: <313011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313011#issuecomment-2119613542
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @getchoo, thanks for the respectful reply.

> 
> i think it's important to note a "feature" of this launcher that has been glossed over in the PR description, but mentioned in the README
> 
> > Offline mode doesn't require a Microsoft account
> 

Yes, I should have noted that clearly.

> at best, this launcher (and distributing it on cache.nixos.org) is in a legal grey area. at worst, this launcher and it's inclusion would be enabler for those wishing to pirate minecraft. this could be quite a risk for nixpkgs that i don't think is worth the benefits; after all, you have inherited a [flake](https://github.com/unmojang/FjordLauncher/blob/2778fe760bfb1042511cffb481d90cc1ad06910f/flake.nix) from the fork that nix users can easily take advantage of

Yeah, I have been on the fence myself about adding DRM back to Fjord Launcher. I forked Fjord Launcher from [PollyMC](https://github.com/fn2006/PollyMC) (since PollyMC has been unmaintained recently), and the PollyMC developer was the one who originally stripped out the DRM check.

My primary goal with Fjord Launcher, and the reason for the fork from Prism, is to support users who don't want to interact with network services that are proprietary and can't be controlled by the user, or to do so as little as possible (downloading the game necessitates interacting with Mojang's servers). The main thing I want to do is support alternative auth servers, but that initial authentication with Microsoft is not a big concern, we could add back the DRM check and it wouldn't matter much to me.

IANAL either, but in my view, PollyMC was in a similar legal gray area as youtube-dl. Could youtube-dl allow users to break YouTube's EULA and download copyrighted material against YouTube's terms? Yes, but publishing youtube-dl itself is (under current norms) not illegal, and many people agree that it serves a public good. Granted, Minecraft feels different since it's a "paid" product and YouTube videos are generally gratis.

I'm curious what other people have to say. If the DRM check prevents Fjord Launcher from being accepted into major repositories like nixpkgs or Flathub, I would rather just add back in the DRM.
