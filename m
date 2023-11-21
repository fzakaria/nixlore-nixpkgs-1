From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero_7: init at 7.0.0-beta
Date: Tue, 21 Nov 2023 16:48:53 +0000
Message-ID: <268612.c1821292079@nixpkgs.nixlore.dev>
In-Reply-To: <268612@nixpkgs.nixlore.dev>
References: <268612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268612#issuecomment-1821292079
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for putting in the work! :sparkling_heart: It is nice to have Zotero 7 beta available to circumvent CVE-2023-5217.

I could replicate that zotero_7 works on x86_64-linux, with the error messages you mentioned.

I see you removed the postPatch (`sed -i '/pref("app.update.enabled", true);/c\pref("app.update.enabled", false);' defaults/preferences/prefs.js`), as the file no longer exists. However, Zotero 7 still comes with an updater binary — do we need to disable the auto-updating mechanism here, or is it enough to not manually install the updater?

I'm not an active nixpkgs contributor, but maybe it's OK to leave the derivations in two separate files, it's the same for the [Julia compiler](https://github.com/NixOS/nixpkgs/blob/e4ad989506ec7d71f7302cc3067abd82730a4beb/pkgs/development/compilers/julia/1.8.nix#L80). I guess the commits should be merged into one before merging though.
