From: "tknawara" <tknawara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions: C# extension can't activate due to old vscode-dotnet-runtime extension version
Date: Tue, 11 Mar 2025 21:30:55 +0000
Message-ID: <389098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389098
X-GitHub-Login: tknawara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I'm managing vscode extensions with nix, I've been trying to install C# extension and csdevkit, I've the following flake.nix file

```nix

  inputs = {
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-vscode-extensions.url = "github:nix-community/nix-vscode-extensions";
  };

  outputs = inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems =
        [ "x86_64-linux" "aarch64-linux" "aarch64-darwin" "x86_64-darwin" ];
      perSystem = { pkgs, system, ... }:
        let
          pkgs = import inputs.nixpkgs {
            config.allowUnfree = true;
            inherit system;
            overlays = [ inputs.nix-vscode-extensions.overlays.default ];
          };
          marketplace = pkgs.vscode-marketplace;
          marketplace-release = pkgs.vscode-marketplace-release;

        in rec {
          _module.args.pkgs = import inputs.nixpkgs { inherit system; };

          packages.vscode = pkgs.vscode-with-extensions.override {
            vscode = (pkgs.vscode.override (previous: {
              commandLineArgs = (previous.commandLineArgs or "")
                + " --enable-features=UseOzonePlatform,WaylandWindowDecorations --ozone-platform=wayland --enable-wayland-ime --password-store=gnome --disable-gpu-sandbox";
            })).fhs;

            vscodeExtensions = (with pkgs.vscode-extensions; [
              ionide.ionide-fsharp
              ms-dotnettools.csdevkit
              ms-dotnettools.csharp
              ms-dotnettools.vscode-dotnet-runtime
            ]) ++ (with marketplace; [
              catppuccin.catppuccin-vsc
              eamodio.gitlens
              github.vscode-github-actions
              github.vscode-pull-request-github
              jnoortheen.nix-ide
              meta.sapling-scm
              vscodevim.vim
            ]) ++ (with marketplace-release; [ ]);
          };

          devShells.default = pkgs.mkShell {
            buildInputs = [ packages.vscode ] ++ (with pkgs; [
              clang
              dotnet-sdk_9
              fantomas
              fsautocomplete
              gdb
              gf
              netcoredbg
              omnisharp-roslyn
              python3
              ruff
              serpl
            ]);
            shellHook = ''
              printf "VSCode with extensions:\n"
              code --list-extensions
            '';

          };
          formatter = pkgs.nixfmt-classic;
        };
    };
}
```

issues:
When opening vscode, I'm getting the following error

```
The C# extension requires at least 2.2.3 of the .NET Install Tool (ms-dotnettools.vscode-dotnet-runtime) extension. Please update to continue
```

### Steps to reproduce

Get the flake locally and try to launch vscode from the terminal via `code .` from a C# project.

### Expected behaviour

C# extension should activate correctly

### Screenshots

![Image](https://github.com/user-attachments/assets/96e7aefd-d132-4e06-a0a4-791f44dec15a)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.6, NixOS, 25.05 (Warbler), 25.05.20250309.e3e32b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/g4ppspdl4fy7hnp4jgjl4ll03v7i08w3-source`

```

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389098
