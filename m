From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnomeExtensions are built questionably
Date: Sat, 16 Dec 2023 01:27:29 +0000
Message-ID: <274579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274579
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/0f10e1681d87c273a5c4a6d1b51d0b419c363793/pkgs/desktops/gnome/extensions/default.nix#L69-L92

Recently I've had to set up my nice home environment atop a Ubuntu 22.04 LTS system, and the code above got me wondering:

- Why lump extensions over several shell versions into the one attset?  Let's say the latest Nixpkgs shell version is 45; let's also say that a user is stuck running 44 or 43; let's further say that they use an extension the latest version of which does not support anything older than 45 any more.  Could be a problem, or am I missing something?
- Why the choice of 3 versions there?  If the idea is to support people who are stuck running Gnome shells that are older then the Nixpkgs Gnome shell, then it stands to reason that what many, if not most, of those people are running is an LTS release of Ubuntu (I mean they could easily be running Centos 7 or whatever, I'm limiting my imagination to actually supportable cases here).  Ubuntu LTS releases come out every 2 years, so 4 shell versions would make more sense given Gnome's half-year release cadence.  Or 5, for good measure.
- What the code above actually does is mostly two things: rearranging the extension set to key on names instead of UUIDs, and applying the needed patches/overrides so that the extensions therein actually, like, work.  I.e. the raw version-specific attsets (`gnome43Extensions`, etc.) contain many extensions that don't, in fact, actually work.  Why are those raw attrsets exposed at all?  I guess unexposing them would be a breaking change now, so how about refactoring the transformation into a function and exposing that in addition, so a person stuck with shell 42 (Ubuntu 22.04, latest LTS, is what it is) can take `gnome42Extensions` and transform it into something usable?  Or, per shell version, exposing both raw and transformed extension sets?

@piegamesde @jtojnar, would love your opinion on this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274579
