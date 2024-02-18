From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlib-bin: cudatoolkit -> redist packages
Date: Sun, 18 Feb 2024 16:49:33 +0000
Message-ID: <288829.rc1493804767@nixpkgs.nixlore.dev>
In-Reply-To: <288829.rc1489878965@nixpkgs.nixlore.dev>
References: <288829@nixpkgs.nixlore.dev> <288829.rc1489878965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288829#discussion_r1493804767
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/test_cuda.py b/pkgs/development/python-modules/jaxlib/test_cuda.py

I just tried to  implement this but ran into an issue with ptxas. The details are available in [this gist](https://gist.github.com/samuela/4f2647dcfe41466586203fba2f2f5d38). In short, jaxlib requires ptxas to be in PATH at run time. We are currently accomplishing this in both the source and binary derivations by symbolically linking it into `$out/bin`:
https://github.com/NixOS/nixpkgs/blob/5e6e6e54a667a183792a855e99905701c58c7650/pkgs/development/python-modules/jaxlib/bin.nix#L219

For reasons I do not yet understand, this is not compatible with `python3.withPackages`. This is a separate issue -- and one that I'd like to resolve -- but absent a quick solution to it, `passthru` does not seem feasible for the time being.

wdyt @SomeoneSerge ?
