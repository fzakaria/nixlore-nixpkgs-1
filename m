From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spaces in path crash nix
Date: Fri, 30 Aug 2024 14:16:11 +0000
Message-ID: <340356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340356
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cross posted from  direnv/direnv#1319

**Describe the bug**
direnv will always fail when the directory or the path has a space in it.

**To Reproduce**
create a folder with spaces and use the flake below

**Expected behavior**
direnv can properly handle spaces

**Environment**
 - OS: nixos

**Additional context**
```bash
~/Desktop/a folder with spaces in the path 
❯ direnv allow
direnv: loading ~/Desktop/a folder with spaces in the path/.envrc
direnv: using flake . --impure
warning: creating lock file '/home/redhawk/Desktop/a folder with spaces in the path/flake.lock'
evaluating derivation 'path:/home/redhawk/Desktop/a%20folder%20with%20spaces%20in%20the%20path#devShells.x86_6direnv: ([/nix/store/bri4plkp5ykp2dvjs1bwzd92z7grp6h7-direnv-2.34.0/bin/direnv export bash]) is taking a while to execute. Use CTRL-C to give up.
error: builder for '/nix/store/xg5qv1rvcyk0svx48hajdbx9scb3i7mz-python3-3.12.4-env.drv' failed with exit code 1;
       last 8 log lines:
       > created 4 symlinks in user environment
       > <stdin>: In function 'main':
       > <stdin>:27:6: error: #error makeCWrapper: Unknown argument folder
       > <stdin>:28:6: error: #error makeCWrapper: Unknown argument with
       > <stdin>:29:6: error: #error makeCWrapper: Unknown argument spaces
       > <stdin>:30:6: error: #error makeCWrapper: Unknown argument in
       > <stdin>:31:6: error: #error makeCWrapper: Unknown argument the
       > <stdin>:32:6: error: #error makeCWrapper: Unknown argument path/.devenv/profile/lib:/nix/store/ryfzkngri1x0i4y28mmka6dxx2jgxq2a-manylinux2014/lib:/nix/store/jfilhsiqdgm4nks2z6labx3iq9qd077a-gcc-13.3.0-lib/lib
       For full logs, run 'nix log /nix/store/xg5qv1rvcyk0svx48hajdbx9scb3i7mz-python3-3.12.4-env.drv'.
error: 1 dependencies of derivation '/nix/store/8wl029q6lmrvdija1674wj0mswdvgxm8-devenv-shell-env.drv' failed to build
direnv: nix-direnv: Evaluating current devShell failed. Falling back to previous environment!
direnv: export +NIX_DIRENV_DID_FALLBACK ~PATH

```
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    devenv.url = "github:cachix/devenv";
  };

  outputs =
    inputs@{ flake-parts, nixpkgs, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [ inputs.devenv.flakeModule ];
      systems = nixpkgs.lib.systems.flakeExposed;

      perSystem =
        { lib
        , pkgs
        , ...
        }:
        {
          # Per-system attributes can be defined here. The self' and inputs'
          # module parameters provide easy access to attributes of the same
          # system.
          devenv.shells.default = {
            # https://devenv.sh/reference/options/
            dotenv.disableHint = true;

            languages.python.enable = true;
            packages = with pkgs; [ ];

            env = { };
          };
        };
    };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340356
