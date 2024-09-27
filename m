From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gamemode scripts are not merged
Date: Fri, 27 Sep 2024 21:09:44 +0000
Message-ID: <343575.c2380063005@nixpkgs.nixlore.dev>
In-Reply-To: <343575@nixpkgs.nixlore.dev>
References: <343575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343575#issuecomment-2380063005
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how would upstream expect you to declare running multiple commands in their INI file?

Gamemode uses [inih](https://github.com/benhoyt/inih) for parsing the config files, which supports multiline strings similarly to python's [configparser](https://docs.python.org/3/library/configparser.html#supported-ini-file-structure). Basically, lines after the first should be indented. I believe this could be done in Nix by using `concatStringsSep "\n  "`. Maybe support for this could be added directly to `pkgs.formats.ini` (as an option)?
