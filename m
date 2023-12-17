From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Constant Moonraker warnings
Date: Sun, 17 Dec 2023 12:57:33 +0000
Message-ID: <273678.c1859164746@nixpkgs.nixlore.dev>
In-Reply-To: <273678@nixpkgs.nixlore.dev>
References: <273678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273678#issuecomment-1859164746
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @eyJhb Oh, nice! Thank you! :) I... briefly spoke to them about this myself, and they, for some _bizarre_ reason, just 'recommended' I use Debian, and seemed totally disinterested in fixing the problem. I'm glad you got something to work! :D

I think they mostly opposed that it was formulated as NixOS is using "hacks" to run their software (which I understand a maintainer does not want to deal with), however, this warning has nothing to do with anything NixOS related as such. :) - But yeah, initially they seemed disinterested in discussing any kind of work-around, but I'm happy that we came to an agreement with the maintainer, without (hopefully), being too much of a inconvenience :)

If anyone wants to run have a temp override, then it's available here

```nix
    package = pkgs.moonraker.overrideAttrs (fAttrs: pAttrs: {
      version = "unstable-2023-12-1$";

      src = pkgs.fetchFromGitHub {
        owner = "Arksine";
        repo = "moonraker";
        rev = "42357891a3716cd332ef60b28af09f8732dbf67a";
        sha256 = "sha256-5w336GaHUkbmhAPvhOO3kNW5q7qTFVw3p0Q+Rv+YdYM=";
      };
    });
```
