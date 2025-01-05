From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lomiri.lomiri-schemas: 0.1.5 -> 0.1.6
Date: Sun, 05 Jan 2025 00:06:16 +0000
Message-ID: <370966.c2571445942@nixpkgs.nixlore.dev>
In-Reply-To: <370966@nixpkgs.nixlore.dev>
References: <370966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370966#issuecomment-2571445942
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes Lomiri crash on startup, in [LAL's `findExistingIcon`](https://gitlab.com/ubports/development/core/lomiri-app-launch/-/blob/a057a37b56b96efddc7f42577407a3a08a0575cf/liblomiri-app-launch/application-icon-finder.cpp#L110). Since it should find [LSS's desktop file](https://gitlab.com/ubports/development/core/lomiri-schemas/-/commit/a1ebd43938652c21e6230bfaf1eabcb3c36e1e70#5aeec74b0c0766cd7fc4d4eecd9b453e6172a5e1_278_277) now, maybe this is the same issue that Morph Browser was having/causing:

https://github.com/NixOS/nixpkgs/blob/6df24922a1400241dae323af55f30e4318a6ca65/pkgs/desktops/lomiri/applications/morph-browser/default.nix#L54-L59

I guess now's the time to look into what's going wrong in LAL, and fix it…

Edit: https://gitlab.com/ubports/development/core/lomiri-app-launch/-/issues/20
