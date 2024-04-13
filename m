From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Basic flake.nix results in `error: attribute 'currentSystem' missing` on `nix build`
Date: Sat, 13 Apr 2024 01:39:45 +0000
Message-ID: <303736.c2052915185@nixpkgs.nixlore.dev>
In-Reply-To: <303736@nixpkgs.nixlore.dev>
References: <303736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303736#issuecomment-2052915185
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela `nix-shell` defaults to impure evaluation, whereas `nix shell` defaults to pure evaluation (unless it is called with `--file`).

> Shouldn't it ought to default to the host system?
that's what it's trying to do, using `builtins.currentSystem`, but that information is not available in pure evaluation mode.

also, you should really be doing `pkgs = nixpkgs.legacyPackages.${system};` to actually import the packages from the flake.  currently you are implicitly asking nix to evaluate the `default.nix` file found in the same directory as the `flake.nix` file.
