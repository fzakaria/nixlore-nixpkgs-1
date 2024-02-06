From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tinygo
Date: Tue, 06 Feb 2024 16:12:00 +0000
Message-ID: <286566.c1930181473@nixpkgs.nixlore.dev>
In-Reply-To: <286566@nixpkgs.nixlore.dev>
References: <286566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286566#issuecomment-1930181473
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A tinygo` or `nix build .#tinygo`.  The package is called from `pkgs/top-level/all-packages.nix`, and you can find `callPackage` arguments there. If arguments are not taken from pkgs without these renaming or modifications, you can not invoke callPackage directly.

The commit points to the problem, not fixing it. To include the package without needing to fix the test failure, you can use `(tinygo.override {  tinygoTests = []; })` or more generally `(tinygo.overrideAttrs (prev: { doCheck = false; }))`. 

However, it's also not advised to add a compiler to your home configuration. Instead, use tools like nix-direnv, devenv or devshell.
