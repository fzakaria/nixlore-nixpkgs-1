From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vinegar: add segrevert patch for wine
Date: Fri, 15 Dec 2023 16:37:32 +0000
Message-ID: <273810.c1858160233@nixpkgs.nixlore.dev>
In-Reply-To: <273810@nixpkgs.nixlore.dev>
References: <273810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273810#issuecomment-1858160233
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also a small heads up, if anyone does want to run vinegar locally for the time being, `wine-ge` from the [nix-gaming flake](https://github.com/fufexan/nix-gaming) works well from personal testing, and don't forget to override the wine package in vinegar

I have tried that one a few times and it never worked unfortunately. 
However, this does work for me:
`(vinegar.override { wine = pkgs.wineWowPackages.staging.overrideDerivation (oldAttrs: { patches = (oldAttrs.patches) ++ [(pkgs.fetchpatch { url = "https://raw.githubusercontent.com/flathub/io.github.vinegarhq.Vinegar/4f2d744c80477e54426299aa171c1f0ea8282d27/patches/wine/segregrevert.patch"; hash = "sha256-GTOBKnvk3JUuoykvQlOYDLt/ohCeqJfugnQnn7ay5+w="; }) ]; }); })`

It does the same thing as what nyabinary posted.
