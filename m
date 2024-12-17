From: "miku4k" <miku4k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenGL GLX extension not supported by display (Steam does not launch) (gpu issues)
Date: Tue, 17 Dec 2024 08:22:49 +0000
Message-ID: <340397.c2547782643@nixpkgs.nixlore.dev>
In-Reply-To: <340397@nixpkgs.nixlore.dev>
References: <340397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340397#issuecomment-2547782643
X-GitHub-Login: miku4k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try setting `services.xserver.videoDrivers` (on wayland too)


for reference, my nixos module for steam, which works with my ryzen 5 5500u
```nix
{ pkgs, ... }:
{
  programs.steam = {
    enable = true;
    gamescopeSession.enable = true;
    protontricks.enable = true;
    extraCompatPackages = with pkgs; [ proton-ge-bin ];
    extraPackages = with pkgs; [
      mangohud
      gamemode
      dotnet-sdk_8
    ];
  };

  programs.gamemode.enable = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };
  services.xserver.videoDrivers = [ "amdgpu" ];
}
```
this is in hardware-configuration.nix, so i think it was automatically set, but just in case
```nix
boot.kernelModules = [ "kvm-amd" ];
```
