From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] code-cursor: 0.49.6 -> 0.50.5
Date: Wed, 21 May 2025 18:42:31 +0000
Message-ID: <408257.c2898897821@nixpkgs.nixlore.dev>
In-Reply-To: <408257@nixpkgs.nixlore.dev>
References: <408257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408257#issuecomment-2898897821
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it better if we have two package "code-cursor" and "code-cursor-latest"?

I've thought about that before. They don't have a consistent "rolling" branch established so "stable" could get ahead of "latest".

You'd also have the same problem that early cursor had: shipping a release and shipping the next one before the first had ever made it through hydra. Then you get people mad at you for not shipping the absolute latest. You also piss off the core maintainers who would (eventually) merge your PR -- many of them aren't fond of closed-source to begin with, let again releases that change every few days.

How much time are you willing to spend maintaining this? I used to be on the forums daily as well as responding to bugs and working to improve the derivation and updateScript. In the past five months, I've probably spent three months of that keeping this package going. (That's three months of 100% working time.) If you move from "stable" to "latest", you can expect to spend that kind of time.

If somebody really wants to run the latest prerelease, nix can be configured to [run an AppImage](https://wiki.nixos.org/wiki/Appimage) directly.

If I were you, I would focus on developing the relationships and understanding the communications channels so you can get this merged right after an update.
