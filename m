From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Basic flake.nix results in `error: attribute 'currentSystem' missing` on `nix build`
Date: Sat, 13 Apr 2024 02:55:24 +0000
Message-ID: <303736.c2053096617@nixpkgs.nixlore.dev>
In-Reply-To: <303736@nixpkgs.nixlore.dev>
References: <303736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303736#issuecomment-2053096617
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also, you should really be doing pkgs = nixpkgs.legacyPackages.${system}; to actually import the packages from the flake.

why should i be using `legacyPackages`? that sounds like... legacy code?

Also, when using `nixpkgs.legacyPackages.${system}` how would one specify `config` options? Eg what's the equivalent of
```
        pkgs = import nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
```
