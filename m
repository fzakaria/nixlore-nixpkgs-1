From: "hcwf" <hcwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenRGB crashes
Date: Sun, 14 Jan 2024 17:57:05 +0000
Message-ID: <267915.c1891018582@nixpkgs.nixlore.dev>
In-Reply-To: <267915@nixpkgs.nixlore.dev>
References: <267915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267915#issuecomment-1891018582
X-GitHub-Login: hcwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the OpenRGB server to run with this config:

```
{ config, pkgs, ... }:

{
  boot = {
    kernelParams = [ "acpi_enforce_resources=lax" ];
    kernelModules = [ "i2c-dev" "i2c-piix4" ];
  };

  hardware = {
    i2c = {
      enable = true;
    };
  };

  environment.systemPackages = with pkgs; [
    i2c-tools
    liquidctl
  ];

  services = {
    hardware.openrgb = {
      enable = true;
      motherboard = "amd";
    };
  };
}
```

It now runs consistently when logging in, but still has some problems with crashes where I need to restart the computer to get the server running again. Those mostly happen when changing configs in the OpenRGB GUI.
It does work most of the time though, so I'm happy for now.
