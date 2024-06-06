From: "asandikci" <asandikci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson_201601w: init at 1.0.1
Date: Thu, 06 Jun 2024 06:27:20 +0000
Message-ID: <316496.c2151502982@nixpkgs.nixlore.dev>
In-Reply-To: <316496@nixpkgs.nixlore.dev>
References: <316496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316496#issuecomment-2151502982
X-GitHub-Login: asandikci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it work for your printer?

Short answer: Yes.

1. Builded package with `nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix { }'` command manually
2. Imported package in nix.conf file with:
```nix
services.printing = {
    enable = true;
    drivers = [/nix/store/xbh5h59ykagh5h528ndfp06mgx26i28n-epson_201601w-1.0.1];
  };

```
3. `sudo nixos-rebuild switch`
4. Done! Now I can see printer drivers in system-config-printer/KDE (or any other printer setup) GUI
![image](https://github.com/NixOS/nixpkgs/assets/94538585/85a27026-5cc8-45ca-9d8d-907d9864af7b)

"Print Test Page"
https://github.com/NixOS/nixpkgs/assets/94538585/73340dab-0c2e-4763-bf1e-c5d09f898268
https://github.com/NixOS/nixpkgs/assets/94538585/7367f001-6faf-4a90-bbc9-1d1d2e8cb8ab

Note: Is the way that I use in first step to build package right? Is it enough to be sure that package could be build without any other dependency? @heisfer
