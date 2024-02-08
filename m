From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Thu, 08 Feb 2024 21:12:18 +0000
Message-ID: <284736.c1934940537@nixpkgs.nixlore.dev>
In-Reply-To: <284736@nixpkgs.nixlore.dev>
References: <284736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284736#issuecomment-1934940537
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I did was:
- Add `https://github.com/NixOS/nixpkgs/archive/master.tar.gz` as a channel.
- Collect garbage and ensure that there is no mathematica in /nix/store.
- Add mathematica from that channel to configuration.nix and run `nixos-rebuild switch --upgrade` (this command should have refetched the channel).

And yet the package installed seems to be still the old one.
