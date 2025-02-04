From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-player: 0.20.3 -> 0.20.4
Date: Tue, 04 Feb 2025 19:56:52 +0000
Message-ID: <377530.c2634933058@nixpkgs.nixlore.dev>
In-Reply-To: <377530@nixpkgs.nixlore.dev>
References: <377530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377530#issuecomment-2634933058
X-GitHub-Login: arminius-smh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right. I now get the same error with `sandbox=true` added, sorry I didn't know about it, thanks for the added comment

I added the cocoa framework, which wasn't enough since I needed another fix for building mac-notification-sys, like already done here: https://github.com/NixOS/nixpkgs/blob/be02d861eace1ba8d9cac31d0493af1032ca4b2f/pkgs/tools/misc/starship/default.nix#L42-L45 or here: https://github.com/NixOS/nixpkgs/blob/c6e957d81b96751a3d5967a0fd73694f303cc914/pkgs/by-name/gh/ghostie/package.nix#L46-L48
 
So I basically copied that over and now it builds on aarch64-darwin with `sandbox=true` as well, if you could confirm @momeemt I'd be grateful in case I have missed something else on my machine since I never use nix on darwin, or darwin for that matter

edit: actually, not sure if the extra darwin dependency is even necessary, it builds without it and only the fix but not sure if it is needed at runtime anyway, I can't find any documentation on the darwin stuff at all and am just doing guess work
