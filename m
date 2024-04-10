From: "sonix07" <sonix07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ollama with CUDA
Date: Wed, 10 Apr 2024 14:34:07 +0000
Message-ID: <303046.c2047724369@nixpkgs.nixlore.dev>
In-Reply-To: <303046@nixpkgs.nixlore.dev>
References: <303046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303046#issuecomment-2047724369
X-GitHub-Login: sonix07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj I've tried your config change with no luck unfortunately I get the same error, but I can confirm that it was working as of yesterday
nix-info:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.25, NixOS, 24.05 (Uakari), 24.05pre608655.ff0dbd94265a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

configuration.nix
```  
hardware.opengl = {
    enable = true;
    driSupport = true;
    driSupport32Bit = true;
    setLdLibraryPath = true;
  };
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    nvidiaPersistenced = true;
    modesetting.enable = true;
    powerManagement.enable = false;
    powerManagement.finegrained = false;
    open = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.production;
  };
```
