From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update `toPythonApplication` section according to RFC 140
Date: Tue, 12 Mar 2024 01:22:36 +0000
Message-ID: <294988.c1989736139@nixpkgs.nixlore.dev>
In-Reply-To: <294988@nixpkgs.nixlore.dev>
References: <294988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294988#issuecomment-1989736139
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think using `toPythonApplication` like this is great! The only thing to watch out for is whether this causes a change in the `.override` interface when you switch from a `toPythonApplication` in `all-packages.nix` to one in `package.nix`. I believe it does, so to prevent breakages you'd have to only use this for new packages or so.

> where `python3Packages` is `python311Packages`. If, for some reason, `python3Packages.youtube-dl` breaks, and the maintainers decide to switch to `python310Packages.youtube-dl`, should we add a line in `all-packages.nix` and specify `youtube-dl = callPackage pkgs/by-name/yo/youtube-dl/package.nix { python3Packages = python310Packages; }`, or should we just change the argument from `python3Packages` to `python310Packages`?

This is indeed a concern, and I agree with your conclusion:

> I personally prefer the second approach, i.e. pin the version in `all-packages.nix` and remove the line to un-pin it. My point is that when it comes to the choice between keeping overriding interface consistent and avoiding `all-packages.nix`, the overriding interface consistency wins.

This is also what is recommended in [`pkgs/by-name/README.md`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults).
