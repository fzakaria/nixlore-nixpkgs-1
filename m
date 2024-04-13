From: "Qyriad" <Qyriad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Basic flake.nix results in `error: attribute 'currentSystem' missing` on `nix build`
Date: Sat, 13 Apr 2024 23:12:40 +0000
Message-ID: <303736.c2053791613@nixpkgs.nixlore.dev>
In-Reply-To: <303736@nixpkgs.nixlore.dev>
References: <303736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303736#issuecomment-2053791613
X-GitHub-Login: Qyriad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also, you should really be doing pkgs = nixpkgs.legacyPackages.${system}; to actually import the packages from the flake. currently you are implicitly asking nix to evaluate the default.nix file found in the same directory as the flake.nix file.

`legacyPackages.${system}` is actually implemented as `import ./. { inherit system; }` — if you're not passing overlays or config options to Nixpkgs, these two forms are equivalent
