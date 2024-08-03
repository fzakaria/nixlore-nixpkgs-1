From: "eqfae" <eqfae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv vaapi support
Date: Sat, 03 Aug 2024 07:12:42 +0000
Message-ID: <331756.c2266600987@nixpkgs.nixlore.dev>
In-Reply-To: <331756@nixpkgs.nixlore.dev>
References: <331756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331756#issuecomment-2266600987
X-GitHub-Login: eqfae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mpv vaapi support works fine for me. Did you install the drivers? See https://wiki.nixos.org/wiki/Accelerated_Video_Playback.
> 
> You can also use https://github.com/NixOS/nixos-hardware if you want to simplify your hardware config. The intel-based profiles will automatically install vaapi drivers.

```
{ pkgs, ... }:

{

# nixpkgs.config.packageOverrides = pkgs: {
#    intel-vaapi-driver = pkgs.intel-vaapi-driver.override { enableHybridCodec = true; };
 # };

  # https://nixos.wiki/wiki/AMD_GPU
  # https://github.com/NixOS/nixos-hardware/blob/master/common/gpu/amd/default.nix
  services.xserver.enable = true;  
  services.xserver.videoDrivers = [ "modesetting" ];
  hardware.amdgpu.initrd.enable = true;
  
  # Enable OpenGL
  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      mesa
    ];
    extraPackages32 = with pkgs.pkgsi686Linux; [
      mesa
    ];
  };
}

    ...
    packages = with pkgs; [
      mpv
      firefox-esr
      #lx-music-desktop
      #vscode
      #lutris
      #wineWowPackages.staging
      #winetricks
	#proton-ge-bin
	#protontricks
	_64gram
	#obsidian
	#obs-studio
    ];
```


```
vo=gpu
gpu-api=d3d11
hwdec=vaapi
gpu-context=wayland

```
or
```
gpu-context=wayland
```
or
```
vo=gpu
# gpu-api=d3d11
# hwdec=vaapi
gpu-context=wayland
```
Playing with sound but no video


In win vk mode I can only use -copy as well, although I haven't tried it in a long time, but to run on non-copy you should need to
"gpu-context=wayland" work

gpu-context=x11vk
gpu-context=x11
The former remains -copy and the latter falls back to waylandvk.
