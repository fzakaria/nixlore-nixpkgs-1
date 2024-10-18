From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Fri, 18 Oct 2024 08:10:50 +0000
Message-ID: <348193.c2421784598@nixpkgs.nixlore.dev>
In-Reply-To: <348193@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#issuecomment-2421784598
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, i did not know `disabledModules` existed. I thought I was going to have to do some awful hacks to make my module work alright with the new NixOS stuff; but just outright disabling the NixOS module would make my flake a *lot* more maintainable, and straight up prevent anyone's system from suddenly breaking when this is merged (because they'll have to manually switch to it).

I'll definitely just be adding that, and then **most of my concerns about compatibility no longer apply**.

for instance, everything I said about the hacks with providing a config option can just go out the window because no such hacks are necessary.

most of the concerns about polkit being hacky and maybe breaking systems in subtle ways no longer apply because this change will be opt in, so at the very least it won't happen just from a nixpkgs update. there remains the question of whether it is fitting to include, on the basis that no other window manage, but there's no need to be paranoid about it subtly causing issues because *it's opt in*.

niri-flake's primary NixOS module will probably be eventually deprecated in favor of this module, but in general niri-flake won't be deprecated because it also does a bunch of other stuff.

still, even though most of the "paranoia"-like concerns are nullified, *do not merge this without my approval* so I can verify that niri-flake can still work smoothly with it and there's a clear upgrade path (in general, providing a clean way to add the rest of its capabilities but use this NixOS module to actually install the package and such)
