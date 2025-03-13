From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Thu, 13 Mar 2025 22:06:46 +0000
Message-ID: <367695.c2722791509@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2722791509
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volfyd could it be that you're referencing regular nixpkgs and not this PR's?

`rocmPackages_6.gfx1100` exist for me, but _only_ on the PR. If you're using flakes, something along the lines of 
```nix
rocmPackages_6 = inputs.nixpkgs-rocm-pr.legacyPackages.${system}.rocmPackages_6.gfx1100;
```
should work.

I'm successfully successfully using it with `gfx1030`
