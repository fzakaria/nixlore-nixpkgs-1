From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tailwindcss
Date: Fri, 25 Oct 2024 10:24:29 +0000
Message-ID: <351137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351137
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all!

It seems like I can't build tailwindcss with an extra plugin.
The issue seem to be node-package wide.

Here it is:

### Steps To Reproduce

`shell.nix`
```nix
let pkgs = import <nixos-unstable> {};
in pkgs.mkShell {
  name = "tailwind";
  buildInputs = [
    (pkgs.pkgs.tailwindcss.overrideAttrs (old: {
      plugins = [ pkgs.pkgs.nodePackages."@tailwindcss/typography" ];
    }))
  ];
  src = null;
  shellHook = "";
} 
```
### Build log
```
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'tailwind'
         whose name attribute is located at /nix/store/zlb6mx5dc6qsb66397k0szgb34lzq5x5-nixos-unstable/nixos-unstable/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildInputs' of derivation 'tailwind'

         at /nix/store/zlb6mx5dc6qsb66397k0szgb34lzq5x5-nixos-unstable/nixos-unstable/pkgs/stdenv/generic/make-derivation.nix:383:7:

          382|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          383|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          384|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: 'utillinux' has been renamed to/replaced by 'util-linux'
```
### Additional context

I think it's related to this line, which was for 20.09. Maybe useless now?

https://github.com/NixOS/nixpkgs/blob/e0464e4/pkgs/development/node-packages/node-env.nix#L7

Maybe related issue: https://github.com/NixOS/nixpkgs/issues/350738

### Notify maintainers

because it's node-packages wide: @Luflosi
because it targets tailwindcss: @adamcstephens

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351137
