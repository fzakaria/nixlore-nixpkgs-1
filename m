From: "ReLoneR1" <ReLoneR1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: mouse capture issue in World of Warcraft
Date: Tue, 15 Oct 2024 00:54:33 +0000
Message-ID: <333806.c2412604341@nixpkgs.nixlore.dev>
In-Reply-To: <333806@nixpkgs.nixlore.dev>
References: <333806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333806#issuecomment-2412604341
X-GitHub-Login: ReLoneR1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I never saw this behavior, but battle.net install script from lutris fails at the very beginning of the installation

here is a an output:
```
Executing cd /home/reloner/.cache/winetricks/corefonts
Downloading https://github.com/pushcx/corefonts/raw/master/arial32.exe to /home/reloner/.cache/winetricks/corefonts
/home/reloner/.local/share/lutris/runtime/winetricks/winetricks: string 1239:  9151 Segmentation fault      (memory image flushed to disk) ${torify} wget "$@"
Executing cd /home/reloner/.cache/winetricks/corefonts
Downloading https://web.archive.org/web/2000/https://github.com/pushcx/corefonts/raw/master/arial32.exe to /home/reloner/.cache/winetricks/corefonts
/home/reloner/.local/share/lutris/runtime/winetricks/winetricks: string 1239:  9203 Segmentation fault      (memory image flushed to disk) ${torify} wget "$@"
------------------------------------------------------
warning: Downloading https://web.archive.org/web/2000/https://github.com/pushcx/corefonts/raw/master/arial32.exe failed
------------------------------------------------------
Monitored process exited.
Initial process has exited (return code: 256)
All processes have quit
Exit with return code 256
```
```
Traceback (most recent call last):
  File "/nix/store/jdhpw2wshsck6v5bjqvd1vc0i247v68p-lutris-unwrapped-0.5.17/lib/python3.12/site-packages/lutris/exception_backstops.py", line 108, in error_wrapper
    return handler(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/jdhpw2wshsck6v5bjqvd1vc0i247v68p-lutris-unwrapped-0.5.17/lib/python3.12/site-packages/lutris/installer/commands.py", line 446, in _monitor_task
    raise ScriptingError(_("Command exited with code %s") % command.return_code)
lutris.installer.errors.ScriptingError: Command exited with code 256
```

The way i installed lutris is:

flake.nix
```
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.05";
    lutrisfix.url = "github:Steinhagen/nixpkgs/lutris-fix-libjanson";
  };

  outputs = { self, nixpkgs, lutrisfix }: 
    let
      system = "x86_64-linux";
      pkgs-lutrisfix = import lutrisfix { inherit system; config.allowUnfree = true; };
    in {
      nixosConfigurations = {
        nixos = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./configuration.nix
          ];
          specialArgs = { inherit pkgs-lutrisfix; };
        };
      };
    };
```

configuration.nix
```
{ config, pkgs, pkgs-lutrisfix, ... }:

{
  environment.systemPackages = (with pkgs; [
    #some 24.05 packages
  ])
  ++
  (with pkgs-lutrisfix; [
    lutris
  ]);
