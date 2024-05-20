From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fjordlauncher: init at 8.3.1
Date: Mon, 20 May 2024 03:13:24 +0000
Message-ID: <313011.r2065269956@nixpkgs.nixlore.dev>
In-Reply-To: <313011@nixpkgs.nixlore.dev>
References: <313011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313011#pullrequestreview-2065269956
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

disclaimer: i am one of the maintainers for both `prismlauncher` in nixpkgs, and prism launcher itself

i think it's important to note a "feature" of this launcher that has been glossed over in the PR description, but mentioned in the README

> Offline mode doesn't require a Microsoft account

per [mojang's EULA](https://www.minecraft.net/en-us/eula):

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

i feel giving access to the game itself with no verification of ownership most definitely falls under letting others get access to it "in a way that is unfair or unreasonable." 

i'm sure you're aware of this as well, as in a [previous statement](https://github.com/PrismLauncher/PrismLauncher/pull/543#issuecomment-1363610459), you specifically said that the DRM lock of prism launcher (that verifies users have an account that owns the game) would help stay "solidly on the side of respecting this rule". this DRM lock is not present in this version of the launcher, and the only real blocker for someone intending to play the game without owning it is the following prompt

![image](https://github.com/NixOS/nixpkgs/assets/48872998/0ee3887d-04ca-4afd-9e84-256a9baf6fad)

IANAL, nor am i trying to endorse taking this project down or anything like that. however, the removal of DRM, admittance that this launcher allows you to easily break local laws, and the clear violation of mojang's EULA (which applies regardless of jurisdiction and is the responsibility of the launcher in this case) leads me to highly recommend against this being merged.

at best, this launcher (and distributing it on cache.nixos.org) is in a legal grey area. at worst, this launcher and it's inclusion would be enabler for those wishing to pirate minecraft. this could be quite a risk for nixpkgs that i don't think is worth the benefits; after all, you have inherited a [flake](https://github.com/unmojang/FjordLauncher/blob/2778fe760bfb1042511cffb481d90cc1ad06910f/flake.nix) from the fork that nix users can easily take advantage of
