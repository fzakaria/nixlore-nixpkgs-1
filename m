From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: use python 3.12, kikit: use python 3.12
Date: Tue, 20 Aug 2024 22:53:43 +0000
Message-ID: <336124.c2299894966@nixpkgs.nixlore.dev>
In-Reply-To: <336124@nixpkgs.nixlore.dev>
References: <336124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336124#issuecomment-2299894966
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran nixpkgs-review against this PR and it failed:

```
$ nix run 'nixpkgs#nixpkgs-review' pr 336124
...
4 packages failed to build:
kicad-testing kicad-testing-small kicad-unstable kicad-unstable-small

10 packages built:
kicad kicad-small kicadAddons.kikit kicadAddons.kikit-library kikit kikit.dist python311Packages.pcbnewtransition python311Packages.pcbnewtransition.dist python312Packages.pcbnewtransition python312Packages.pcbnewtransition.dist

error: build log of '/nix/store/w1m8qni894yaqv7xdsa03apgypl76kn6-kicad-testing-8.0-2024-02-23.drv^*' is not available
error: build log of '/nix/store/pvpk0zk3z8z0zvbz0dpy85xxm0m92vb5-kicad-testing-8.0-2024-02-23' is not available
error: build log of '/nix/store/fgvqwaadmflp721hhzcsm5waj7qfigk9-kicad-testing-small-8.0-2024-02-23.drv^*' is not available
error: build log of '/nix/store/bb73jszp1xpwc4qd6cxn97r4nj9a0320-kicad-testing-small-8.0-2024-02-23' is not available
error: build log of '/nix/store/mbk7q4sc5zsxp1m145f3gzja8fkrsfc3-kicad-unstable-b7b64d959f.drv^*' is not available
error: build log of '/nix/store/b0b8pw4plv0miqiggn2yfkmmbkjs67gh-kicad-unstable-b7b64d959f' is not available
error: build log of '/nix/store/xdylhpgk4rzj72gprijlq4q4qzwgfcfk-kicad-unstable-small-b7b64d959f.drv^*' is not available
error: build log of '/nix/store/jvj064z9ksi6xk5g6fzqhxdwpgf7s8i5-kicad-unstable-small-b7b64d959f' is not available
```

I don't think I introduced any of these build failures. I believe they would all be resolved by https://github.com/NixOS/nixpkgs/pull/335314.
