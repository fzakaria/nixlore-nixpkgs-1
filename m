From: "XBagon" <XBagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: defaults to google search engine
Date: Sat, 18 Jan 2025 07:11:57 +0000
Message-ID: <344417.c2599587809@nixpkgs.nixlore.dev>
In-Reply-To: <344417@nixpkgs.nixlore.dev>
References: <344417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344417#issuecomment-2599587809
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I investigated this a bit and from my understanding there are several things not working.
First `program.firefox` writes its `policies.json` into `/etc/firefox/` (unsure why?): https://github.com/NixOS/nixpkgs/blob/e24b4c09e963677b1beea49d411cd315a024ad3a/nixos/modules/programs/firefox.nix#L323-L329
Which then overrides any `policies.json` specific to installations (like Firefox, Librewolf) that were created here: https://github.com/NixOS/nixpkgs/blob/6b889f5d265db55020811b99189431288b2a655b/pkgs/applications/networking/browsers/firefox/wrapper.nix#L421-L423
So I tried just removing the whole `environment.etc` part from the firefox module, which resulted in the Pocket icon disappearing and uBlock Origin getting automatically added. So it seemed to work, but Google was still here and I checked the Browser Console, which confirmed the loading of the original Librewolf `policies.json` and an error `Policy SearchEngines is only allowed on ESR`. (Needs this enabled https://support.mozilla.org/en-US/kb/debugging-policy-issues) 
Which then led me to this fix:
[https://gitlab.com/librewolf-community/browser/linux/-/commit/4d2d452f](https://gitlab.com/librewolf-community/browser/linux/-/commit/4d2d452fd14978449a98ecc9713f18e33b774376#9b9baac1eb9b72790eef5540a1685306fc43fd6c_127_125),
which is quite old and I couldn't find in the [new repo](https://codeberg.org/librewolf/source), but maybe this is just missing, as it was in a buildscript and the nixpkgs is just applying the patches as far as I understand?

And there are definitely more things missing, like the [uBlock Origin assets](https://codeberg.org/librewolf/source/src/branch/main/assets/uBOAssets.json), which probably just aren't copied over.
