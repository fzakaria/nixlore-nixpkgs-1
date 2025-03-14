From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/factorio: better support for Factorio mods
Date: Fri, 14 Mar 2025 06:00:59 +0000
Message-ID: <388285.c2723693158@nixpkgs.nixlore.dev>
In-Reply-To: <388285@nixpkgs.nixlore.dev>
References: <388285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388285#issuecomment-2723693158
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of this looks pretty good, note that `.deps` and the code that uses it was for mod dependencies, not nix.

I think the mod-list.json stuff that enables space age internal mods is a no brainer, I haven't touched this code in over a year and haven't gotten to playing SA yet, nor can I convince my friends to play factorio often.

but for the rest, Personally I'm torn, on one hand I do like the idea of using lock files, but that only really works when the entire eco system is pedantic about versioning and using lock files themselves, Factorio modding is not that, and nixpkgs tends to avoid using lock files as a default as well, places like emacsPackages and haskellPackages could have lock file importing, but they don't from what I've seen, but on the other hand the current dependency resolution is fundamentally broken due to cycles.

I have considered removing most of the opinionated stuff out of nixpkgs, and leaving just enough for a 3rd party repo (like mine) to work independently, it makes development easier as you're not forking nixpkgs to fix or change the derivation, or having to get a 3rd party to approval nixpkgs changes all the time.

I think I'm about favour of merging your code, simply because I haven't kept the code maintained and it's fundamentally broken, and my repo is ugly asf, but I prefer my method for keeping mods up to date without 3rd party tools.

feel free to take any of it and merge it with your project if you have any ideas.
