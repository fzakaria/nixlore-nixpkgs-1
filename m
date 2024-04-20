From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix Commands Segfault when Updating Nixpkgs Input in a Flake.
Date: Sat, 20 Apr 2024 22:33:32 +0000
Message-ID: <305640.c2067804538@nixpkgs.nixlore.dev>
In-Reply-To: <305640@nixpkgs.nixlore.dev>
References: <305640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305640#issuecomment-2067804538
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to build your config as-is:
```
$ nixos-rebuild build-vm --flake github:DrMkdaddy/NixOS-Config#nixos
building the system configuration...
error:
       … while calling the 'seq' builtin
         at /nix/store/v4pcs3nzx54m5bmxd39win0rgl2d2hbx-source/lib/modules.nix:322:18:
          321|         options = checked options;
          322|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          323|         _module = checked (config._module);

       … while calling the 'throw' builtin
         at /nix/store/v4pcs3nzx54m5bmxd39win0rgl2d2hbx-source/lib/modules.nix:298:18:
          297|                     ''
          298|             else throw baseMsg
             |                  ^
          299|         else null;

       error: The option `nixpkgs.packageOverrides' does not exist. Definition values:
       - In `/nix/store/32qh1x2n4n7xjypklyxldigj50za1anx-source/nixos/configuration.nix': <function>
```
note that `packageOverrides` have been deprecated for years in favour of overlays
