From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.mu4e: patch in mu binary
Date: Fri, 21 Mar 2025 15:06:49 +0000
Message-ID: <391791.c2743660806@nixpkgs.nixlore.dev>
In-Reply-To: <391791@nixpkgs.nixlore.dev>
References: <391791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391791#issuecomment-2743660806
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot test the full NixOS version right now, but I have created a little snippet that builds a NixOS:
```nix
# default.nix
{
  nixosEval ? import <nixpkgs/nixos/lib/eval-config.nix>,
}:

nixosEval {
  modules = [
    (
      {
        pkgs,
        nur,
        modulesPath,
        ...
      }:
      {
        imports = [
          "${modulesPath}/installer/cd-dvd/installation-cd-base.nix"
        ];
        environment.systemPackages = [
          (pkgs.emacs.pkgs.withPackages (epkgs: [ epkgs.mu4e ]))
        ];
        system.stateVersion = "25.05";
      }
    )
  ];
}
```
If you build it via `nix-build -A config.system.build.toplevel` , I cannot see the `mu` binary in the resulting path:
```
$ ls result/sw/bin/mu
ls: cannot access 'result/sw/bin/mu': No such file or directory
$
```
It may still work, but I still do not understand how. We can gladly close this if this is supposed to work, but I still have one more question. We are still patching a lot of emacs packages this way. Why do we not switch to `propagatedUserEnvPkgs` for the other ones? Are the downsides documented somewhere?
