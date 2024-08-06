From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dictionary warnings during GNOME Evolution startup
Date: Tue, 06 Aug 2024 15:50:59 +0000
Message-ID: <332736.c2271616574@nixpkgs.nixlore.dev>
In-Reply-To: <332736@nixpkgs.nixlore.dev>
References: <332736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332736#issuecomment-2271616574
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you install the spell checker dictionaries?

Evolution uses gspell, which uses Enchant, so you will need to install one of the dictionaries for it.

At least hunspell dictionaries like `hunspellDicts.de_DE` should just work in `environment.systemPackages` since hunspell data directory is in `environment.pathsToLink`:

https://github.com/NixOS/nixpkgs/blob/4c33e4b301d5a6e8d2ce95e5047b6d92f793971d/nixos/modules/config/system-path.nix#L155
