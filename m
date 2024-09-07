From: "AlisterH" <AlisterH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dictionary warnings during GNOME Evolution startup
Date: Sat, 07 Sep 2024 10:44:06 +0000
Message-ID: <332736.c2335148657@nixpkgs.nixlore.dev>
In-Reply-To: <332736@nixpkgs.nixlore.dev>
References: <332736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332736#issuecomment-2335148657
X-GitHub-Login: AlisterH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not using Evolution (or German dictionaries), but I see the same "Impossible to create an Enchant dictionary for the language code..." error when trying to use mousepad with aspell dictionaries.  Using hunspell dictionaries instead works. 

I guess it is related to this in `https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/aspell/aspell-with-dicts.nix`:
```
# Beware of that `ASPELL_CONF` used by this derivation is not always
# respected by libaspell (#28815) and in some cases, when used as
# dependency by another derivation, the passed dictionaries will be
# missing. However, invoking aspell directly should be fine.
```
