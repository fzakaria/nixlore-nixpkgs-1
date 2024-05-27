From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to apply a overlay to my system, unsure if bug or unclear documentation.
Date: Mon, 27 May 2024 22:00:34 +0000
Message-ID: <315193.c2134086881@nixpkgs.nixlore.dev>
In-Reply-To: <315193@nixpkgs.nixlore.dev>
References: <315193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315193#issuecomment-2134086881
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the error tells you there's no `lib` defined when you use it (it is also not in `lib/modules.nix`; nix traces are read from bottom to top: the final error site is the one at the end, which is inside your config). Have you added it to the top-level `{pkgs, lib, ...}:` argument list of you module? Otherwise, it will not be in scope. Unfortunately, that line is not included in your screen shot.

As a side note: when opening such issues, please provide your errors & configs as text listings, not screenshots. This'll make them easier to go & search through (and also prevents unintentionally leaving out such details).

Also, I am somewhat mystified at how you decided that I was maintainer of any of the things you are dealing with here. I am not, even if I'm answering now since I just happened to have time & nothing else to do.

> Follow the documentation to use nixpkg.overlay: [https://wiki.nixos.org/wiki/Overlays](https://github.com/NixOS/nixpkgs/issues/url)

I am also not sure why you thought adding a wrong link here was appropriate.
