From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlpui: init at 1.6.5
Date: Sun, 28 Apr 2024 09:01:38 +0000
Message-ID: <305278.c2081400006@nixpkgs.nixlore.dev>
In-Reply-To: <305278@nixpkgs.nixlore.dev>
References: <305278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305278#issuecomment-2081400006
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update:
I ran this ever since implementing without issues. It is not possible to reset to "clean" defaults however. Config fields that were at any point defined in tlpui will always be defined in tlpui. Further, uninstalling tlpui does not remove the config fields defined by it. This might in itself be an issue in regards to nix inherent concept to only have things affect the system that are also listed in the config.
Likely the cleaner option would be to have nix still define the config in `/etc/tlp.conf` and somehow figure out how to coerce tlpui to place its configs in `/etc/tlp.d`. This would still mean uninstalling tlpui would have the tlpui config file remain on the system, but the nix defined config would take priority.

If anyone familiar enough with tlpui to know how we can set it to use a config in /etc/tlp.d/* ? One option would be to patch the path lookup in https://github.com/d4nj1/TLPUI/blob/master/tlpui/settingshelper.py#L23 but that might not be the best of ideas
