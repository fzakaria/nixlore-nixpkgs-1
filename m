From: "pan93412" <pan93412@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban no longer starting after python 3.12 upgrade (unstable)
Date: Tue, 09 Jul 2024 10:48:25 +0000
Message-ID: <325803.c2217311213@nixpkgs.nixlore.dev>
In-Reply-To: <325803@nixpkgs.nixlore.dev>
References: <325803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325803#issuecomment-2217311213
X-GitHub-Login: pan93412
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, thanks - I only looked in issues! I'm sure that'll do it.

For reference, this is my patched Nix system configuration flake:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nixpkgs-fail2ban.url = "github:pan93412/nixpkgs/fail2ban-update";
  };

  outputs = { self, nixpkgs, nixpkgs-fail2ban, ... }:
  let
    nixpkgs-fail2ban-pkgs = import nixpkgs-fail2ban { system = "x86_64-linux"; };
  in
  {
    nixosConfigurations."hostname" = nixpkgs.lib.nixosSystem {
      specialArgs = {
        nixpkgs-fail2ban = nixpkgs-fail2ban-pkgs;
      };

      system = "x86_64-linux";
      modules = [
        ./machine/linux.nix
      ];
    };
  };
}
```

```nix
{ pkgs, nixpkgs-fail2ban, ... }:
{
  services.fail2ban.enable = true;
  services.fail2ban.package = nixpkgs-fail2ban.fail2ban;
}
```

Not sure if this is a good practice. At least it works on my machine.
