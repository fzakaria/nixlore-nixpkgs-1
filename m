From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/qemu-vm: add opengl hardware acceleration option
Date: Sun, 07 Jan 2024 10:33:35 +0000
Message-ID: <279009.c1880019363@nixpkgs.nixlore.dev>
In-Reply-To: <279009@nixpkgs.nixlore.dev>
References: <279009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279009#issuecomment-1880019363
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are the mkMerge necessary for the merging or could you get away with a simple lib.optional and ++ ?

Oh I would normally would use `lib.optional(s)` but I was just following along with what was already defined in the module for consistency.

I was just starting to replace all uses of `mkMerge` with `lib.optional(s)`, but then looked into it more and based on https://discourse.nixos.org/t/mkif-vs-if-then/28521/2, I think it would be better to stick with `mkMerge`.

> Is there a way to easily verify it's doing what it's supposed to do on a x86 machine? Just running some FPS stuff?

I was verifying the change through my [nixos config](https://gitlab.com/kira-bruneau/nixos-config) with `--override-input`, but here's a more minimal flake to try out:
```nix
{
  inputs.nixpkgs.url = "github:kira-bruneau/nixpkgs/qemu-vm-opengl";

  outputs = { self, nixpkgs }: {
    packages.x86_64-linux.default = (nixpkgs.lib.nixosSystem {
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
      modules = [
        ({ pkgs, ... }: {
          system.stateVersion = "23.11";
          programs.sway.enable = true;
          services.getty.autologinUser = "root";
          programs.bash.loginShellInit = ''
            if [ "$(tty)" = "/dev/tty1" ]; then
              sway --config ${pkgs.writeText "glxgears" ''
                exec ${pkgs.mangohud}/bin/mangohud ${pkgs.mesa-demos}/bin/glxgears -fullscreen
              ''}
            fi
          '';
        })
      ];
    }).config.system.build.vm;
  };
}
```

**Before:**
![image](https://github.com/NixOS/nixpkgs/assets/382041/35613149-00f6-4ca9-8112-77fa90561f6a)

**After:**
![image](https://github.com/NixOS/nixpkgs/assets/382041/03ff3ebd-4158-4829-bd71-71328f62eaad)

I didn't add a new test for this because hardware acceleration can't be used within the context of a test, but I updated a bunch of existing tests to enable it when running interactively.

For example: 
```shell
nix run github:kira-bruneau/nixpkgs/qemu-vm-opengl#nixosTests.gnome.driverInteractive
>>> start_all()
```
