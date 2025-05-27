From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/console: useXkbConfig is broken
Date: Tue, 27 May 2025 22:20:54 +0000
Message-ID: <411374.c2914308812@nixpkgs.nixlore.dev>
In-Reply-To: <411374@nixpkgs.nixlore.dev>
References: <411374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411374#issuecomment-2914308812
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you see the failure at system build time or bot/run time? I tried to reproduce it on a minimal flake (to bisect) and I don't see any errors. Looks like I need some bits of xorg client.

```nix
# cat flake.nix
{
  description = "A minimal VM to bisect the bug";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs";

  outputs = { self, nixpkgs }: {
    nixosConfigurations = {
      vm = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ({ pkgs, ... }: {
            services.xserver.xkb.layout = "us,il";
            console.useXkbConfig = true;
          })
        ];
      };
    };
  };
}
```
