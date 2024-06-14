From: "Garulf" <Garulf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine won't work with Cuda
Date: Fri, 14 Jun 2024 00:42:45 +0000
Message-ID: <305891.c2167012061@nixpkgs.nixlore.dev>
In-Reply-To: <305891@nixpkgs.nixlore.dev>
References: <305891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305891#issuecomment-2167012061
X-GitHub-Login: Garulf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After upgrading from NixOS 23.11 to 24.05 I am seeing the exact same error with sunshine.

Config:
```
{ config, pkgs, lib, ...}:

let
  sunshineOverride = pkgs.sunshine.override {
    cudaSupport = true;
    stdenv = pkgs.cudaPackages.backendStdenv;
  };
in

with lib;

{

  environment.systemPackages = with pkgs; [
    sunshineOverride
  ];

  services.sunshine = {
    package = sunshineOverride;
    enable = true;
    autoStart = true;
    capSysAdmin = true;
    openFirewall = true;
  };
}
```

Is this ```'``` following "stdenv" a typo on unstable?

https://github.com/NixOS/nixpkgs/blob/57d6973abba7ea108bac64ae7629e7431e0199b6/pkgs/servers/sunshine/default.nix#L51
