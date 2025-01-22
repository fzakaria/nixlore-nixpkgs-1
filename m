From: "frederickjjoubert" <frederickjjoubert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender 4.3.2 crashes under certain conditions
Date: Wed, 22 Jan 2025 03:49:38 +0000
Message-ID: <369850.c2606227813@nixpkgs.nixlore.dev>
In-Reply-To: <369850@nixpkgs.nixlore.dev>
References: <369850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369850#issuecomment-2606227813
X-GitHub-Login: frederickjjoubert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to add blender to my `flake.nix`:
```
environment.systemPackages =
        [ 
          pkgs.blender
        ];
```
I get this error when I build:
```
error: interrupted by the user
jacques@JJ-MBP:~/.config/nix-darwin/ > darwin-rebuild switch --flake ~/.config/nix-darwin#JJ-MBP
building the system configuration...
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'darwin-system-24.11.cae8d1c'
         whose name attribute is located at /nix/store/wqmgzfz49ava6nxzbsnvxczzp0v8vh30-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'activationScript' of derivation 'darwin-system-24.11.cae8d1c'
         at /nix/store/9r8mld5icj42q90pqilk3p3hfwcdfair-source/modules/system/default.nix:97:7:
           96|
           97|       activationScript = cfg.activationScripts.script.text;
             |       ^
           98|       activationUserScript = cfg.activationScripts.userScript.text;

       … while evaluating the option `system.activationScripts.script.text':

       … while evaluating definitions from `/nix/store/9r8mld5icj42q90pqilk3p3hfwcdfair-source/modules/system/activation-scripts.nix':

       … while evaluating the option `system.activationScripts.applications.text':

       … while evaluating definitions from `/nix/store/9r8mld5icj42q90pqilk3p3hfwcdfair-source/modules/system/applications.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘blender-4.2.3’ in /nix/store/wqmgzfz49ava6nxzbsnvxczzp0v8vh30-source/pkgs/applications/misc/blender/default.nix:439 is marked as broken, refusing to evaluate.
```
Is this related to this current open issue or should I make a new issue?
