From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: live555
Date: Fri, 01 Mar 2024 21:37:20 +0000
Message-ID: <280885.c1973958677@nixpkgs.nixlore.dev>
In-Reply-To: <280885@nixpkgs.nixlore.dev>
References: <280885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280885#issuecomment-1973958677
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello! Am I need to overlay this package to change it's url until the next version?

This should work:
```nix
nixpkgs = {
  overlays = [
    (final: prev: {
      live555 = prev.live555.overrideAttrs rec {
        version = "2024.02.28";
        src = prev.fetchurl {
          url = "http://www.live555.com/liveMedia/public/live.${version}.tar.gz";
          sha256 = "sha256-5WjtkdqoofZIijunfomcEeWj6l4CUK9HRoYAle2jSx8=";
        };
      };
    })
  ];
};
```
