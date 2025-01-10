From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam no longer starts due to dconf profile
Date: Fri, 10 Jan 2025 15:37:30 +0000
Message-ID: <372216.c2582981915@nixpkgs.nixlore.dev>
In-Reply-To: <372216@nixpkgs.nixlore.dev>
References: <372216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372216#issuecomment-2582981915
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can anyone share a working config to start steam with? I couldn't get it to start with this:

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs =
    { nixpkgs, ... }:
    {
      nixosConfigurations.test = nixpkgs.lib.nixosSystem {
        modules = [
          (
            { modulesPath, pkgs, ... }:
            let
              inherit (builtins) attrValues;
            in
            {
              nixpkgs.hostPlatform = "x86_64-linux";
              system.stateVersion = "24.05";

              nixpkgs.config.allowUnfree = true;
              programs = {
                steam.enable = true;
                sway = {
                  enable = true;
                  xwayland.enable = true;
                };
              };
              users.users.test = {
                password = "meow";
                isNormalUser = true;
                group = "wheel";
                createHome = true;
              };
              users.mutableUsers = false;
            }
          )
        ];
      };
    };
}
```

Though I could start sway and foot within sway.

![image](https://github.com/user-attachments/assets/6011fa94-cb44-4396-8597-8b76fbca0414)


Sorry for the small text, I'm not familiar with qemu, and somehow even trying to send the output to termbin.com was unsuccessful.
