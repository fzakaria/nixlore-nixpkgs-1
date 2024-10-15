From: "thomasfinstad" <thomasfinstad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: OpenGamepadUI
Date: Tue, 15 Oct 2024 17:09:17 +0000
Message-ID: <292079.c2414570802@nixpkgs.nixlore.dev>
In-Reply-To: <292079@nixpkgs.nixlore.dev>
References: <292079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292079#issuecomment-2414570802
X-GitHub-Login: thomasfinstad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShadowApex I have been working on powerstation (https://github.com/thomasfinstad/PowerStation-nix) as my first attempt at a nix pkg the last days so maybe it will be useful to you, it should be completely smooth by having the service be a dbus type, but I have yet to learn how to make a flake into a module (if I am even understanding the concept correctly), so two options seems needed in addition to adding the package. 
```nix
...
  inputs = {
...
    powerstation.url = "github:thomasfinstad/PowerStation-nix";
    powerstation.flake = true;
  };
...
```
```nix
... 
  services.dbus.packages = with pkgs; [
    inputs.powerstation.packages.${pkgs.system}.default
  ];

  systemd.packages = with pkgs; [
    inputs.powerstation.packages.${pkgs.system}.default
  ];

  environment.systemPackages = with pkgs; [
    inputs.powerstation.packages.${pkgs.system}.default
....
```
