From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit with deepClone cannot checkout tags
Date: Sun, 04 Aug 2024 10:06:03 +0000
Message-ID: <303326.c2267484479@nixpkgs.nixlore.dev>
In-Reply-To: <303326@nixpkgs.nixlore.dev>
References: <303326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303326#issuecomment-2267484479
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can't reproduce on current unstable: 

```
$ cat flake.nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs?rev=867b53a94efa3f625fc433141aa845d13ce7897d";
  outputs = { nixpkgs, ... }: {
    packages.x86_64-linux = let inherit (nixpkgs.legacyPackages.x86_64-linux) fetchgit; in {
      bad = fetchgit {
        url = "https://github.com/blinksh/mosh-server";
        rev = "mosh-1.4.0+blink-17.3.0";
        hash = "sha256-2b3nHyfbCmNWvESS8zhdTlY+PDrdn/7FytWlXqiiRaY=";
        deepClone = true;
      };
    };
  };
}
```
