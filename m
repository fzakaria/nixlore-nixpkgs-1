From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pollymc-unwrapped: init at 8.0
Date: Wed, 10 Jul 2024 06:29:40 +0000
Message-ID: <325889.r2168144843@nixpkgs.nixlore.dev>
In-Reply-To: <325889@nixpkgs.nixlore.dev>
References: <325889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325889#pullrequestreview-2168144843
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is largely going to be a copy and paste of my comment in https://github.com/NixOS/nixpkgs/pull/313011, which itself is based on pollymc

According to the README, one of the main features of pollymc is that

> Offline mode doesn't require an account.


Per [Mojang's EULA](https://www.minecraft.net/en-us/eula):

> When you buy our games, that means you can download, install, and play them.  For the server version of Minecraft: Java Edition, you can install it on a server and host online play.
>
> However, you must not distribute anything we've made unless we specifically agree to it. By "distribute anything we've made" what we mean is:
>
> - give copies of our game software or content to anyone else;
> - make commercial use of anything we've made;
> - try to make money from anything we've made; or
> - **let other people get access to anything we've made in a way that is unfair or unreasonable.**
>
> And so that we are crystal clear, "the game" or "what we have made" includes, but is not limited to, the  Services, plus any other games we might publish in the future. It also includes updates, patches, downloadable or Marketplace content, add-ons, or modified versions of a game, part of those things, merchandise, audio-visual content, or anything else we've made.

I feel giving access to the game itself with no verification of ownership most definitely falls under letting others get access to it "in a way that is unfair or unreasonable." It seems this is this project's specific intention as well given the description of it being a "DRM-free Prism Launcher fork", along with it including not-so-subtle references to what is being done here

![image](https://github.com/NixOS/nixpkgs/assets/48872998/52299828-ae88-4b0b-a079-5833ad756603)

IANAL, nor am i trying to endorse taking this project down or anything like that; however, the possibility of violating local laws here and the clear violation of mojang's EULA (which applies regardless of jurisdiction and is the responsibility of the launcher in this case) leads me to highly recommend against this being merged

At best, this launcher (and distributing it on cache.nixos.org) is in a legal grey area. At worst, this launcher and it's inclusion would be enabler for those wishing to pirate Minecraft. This could be quite a risk for nixpkgs that i don't think is worth the benefits given upstream [has a flake](https://github.com/fn2006/PollyMC/blob/99cb41421de285ed02127a9dc5bdef3df01e364c/flake.nix)

Lastly - and aside from everything previously discussed - this launcher is unmaintained. As of today, it's last commit was [8 months ago](https://github.com/fn2006/PollyMC/commit/99cb41421de285ed02127a9dc5bdef3df01e364c) and since then projects like the aforementioned [Fjord](https://github.com/unmojang/FjordLauncher) have stepped up as a replacement. I don't see much point in adding a package that's in this state
