From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Thu, 08 Feb 2024 17:10:50 +0000
Message-ID: <284736.c1934570874@nixpkgs.nixlore.dev>
In-Reply-To: <284736@nixpkgs.nixlore.dev>
References: <284736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284736#issuecomment-1934570874
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry. That was my fault.

I looked at [the nixpkgs pr tracker](https://nixpk.gs/pr-tracker.html?pr=285982) and saw that your fix was already live on unstable, so I just collected garbage and ran `nixos-rebuild switch --upgrade` and thought that this would update the package to the fixed version. It seems that I was wrong. I looked at the launch script of mathematica and found there were no "dbus" mentioned.

I then ran `NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:herberteuler/nixpkgs/446a6771a60a44d39fb832ea206ad1b2fef1757d#mathematica`, it built the fixed version and I got it run successfully without any tweaking.

How exactly can I rebuild mathematica from unstable, though?
