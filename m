From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixVersions: re-add nix_2_18
Date: Wed, 29 Jan 2025 23:53:50 +0000
Message-ID: <377844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377844
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I expect some disagreement on this, but I wanted to actually make an issue since [others](https://github.com/NixOS/nixpkgs/pull/364757) have shared [similar sentiments](https://github.com/NixOS/nixpkgs/pull/359215#issuecomment-2540204843)).

Much work went into updating the default Nix version from 2.18 to 2.24 this autumn, and many regressions were resolved. This work is admirable, and I wholeheartedly agree with the decision to make 2.24 the default version. However, there are still unfixed regressions introduced since 2.18, and I think removing every single Nix version between 2.3 and 2.24 was done a bit hastily. 

I'm specifically opening this because of https://github.com/NixOS/nix/issues/10575, which makes it impossible for me to run `nix flake update` successfully on anything past 2.20. There are also other issues such as https://github.com/NixOS/nix/issues/10683 which still persist, and likely more that I can't think of off the top of my head. 

I mean no ill will towards the Nix team - there's an inordinate number of users of Nix in comparison to the amount of people with knowledge of the Nix codebase. But to quote [CONTRIBUTING.MD](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md):
> Because every version of a package in Nixpkgs creates a potential maintenance burden, old versions of a package should not be kept unless there is a good reason to do so. 

We already have 2.3 still around, which isn't marked as an "unsafe package" or anything. I don't think it's unreasonable to request a similar exception be made be made for 2.18, at least for the time being. 

Final note - the only solution for a `nixpkgs-unstable` consumer right now dealing with these regressions is to 
- get an older version of Nix from 24.11 
- use Lix
- Compile an older version of Nix themselves

24.11 is relatively new, so this isn't much of an issue at the moment. But, as time goes on and 24.11 eventually reaches EOL, Lix will be the obvious solution here. If that's deemed an acceptable solution, great! It's the solution I'll be using personally for my rebuild script. But if there's any desire for an version of CppNix that doesn't face these regressions, there won't be one.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377844
