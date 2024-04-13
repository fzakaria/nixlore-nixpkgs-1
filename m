From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Basic flake.nix results in `error: attribute 'currentSystem' missing` on `nix build`
Date: Sat, 13 Apr 2024 01:47:52 +0000
Message-ID: <303736.c2052939704@nixpkgs.nixlore.dev>
In-Reply-To: <303736@nixpkgs.nixlore.dev>
References: <303736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303736#issuecomment-2052939704
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perhaps we could change impure.nix to do something like `builtins.currentSystem or throw "it seems you are trying to load nixpkgs in pure evaluation mode, please specify system"`

we could even check for the presence of `builtins.getFlake` to decide if we should give flake-related hints, like recommending using `legacyPackages.${system}`.
