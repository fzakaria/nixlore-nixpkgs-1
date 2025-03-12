From: "tknawara" <tknawara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode csdevkit not able to start
Date: Wed, 12 Mar 2025 20:42:29 +0000
Message-ID: <389351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389351
X-GitHub-Login: tknawara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

csdevkit plugin in vscode is not able to start, it starts by looking at a .Net runtime installation (version 8.0.x) and doesn't manage to find it, I have the following flake

 flake.nix
```nix
{
  inputs = {
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    nixpkgs.url = "github:NixOS/nixpkgs?ref=master";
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
          dotnet = with pkgs.dotnetCorePackages;
            combinePackages [
              sdk_8_0-bin
              runtime_8_0-bin
              aspnetcore_8_0-bin

              sdk_8_0_1xx-bin

              sdk_9_0-bin
              runtime_9_0-bin
              aspnetcore_9_0-bin
            ];

        in rec {
          _module.args.pkgs = import inputs.nixpkgs { inherit system; };

          packages.vscode = pkgs.vscode-with-extensions.override {
            vscode = (pkgs.vscode.override (previous: {
              commandLineArgs = (previous.commandLineArgs or "")
                + " --enable-features=UseOzonePlatform,WaylandWindowDecorations --ozone-platform=wayland --enable-wayland-ime --password-store=gnome --disable-gpu-sandbox";
            })).fhs;

            vscodeExtensions = (with pkgs.vscode-extensions; [
              ms-dotnettools.vscode-dotnet-runtime
              ms-dotnettools.csdevkit
              ms-dotnettools.csharp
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

          devShells.default = pkgs.mkShell rec {
            buildInputs = [ packages.vscode ] ++ (with pkgs; [
              clang
              dotnet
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
              export LD_LIBRARY_PATH=${pkgs.lib.makeLibraryPath buildInputs}
            '';
            DOTNET_ROOT = "${dotnet}";
          };
          formatter = pkgs.nixfmt-classic;
        };
    };
}
```
In my flake I've installed different dotnet sdk/runtime versions, but still vscode plugins that relies on .Net (like C# extension) are not able to find it. I also have the following .vscode/settings.json

 .vscode/settings.json
```json
{
  "dotnetAcquisitionExtension.sharedExistingDotnetPath": "/nix/store/2l9vzmd8f4f77r9zxcldxipvkacw83wf-dotnet-wrapped-combined/share/dotnet",
  "dotnetAcquisitionExtension.allowInvalidPaths": true,
  "dotnetAcquisitionExtension.existingDotnetPath": [
    {
      "extensionId": "ms-dotnettools.csharp",
      "path": "/nix/store/2l9vzmd8f4f77r9zxcldxipvkacw83wf-dotnet-wrapped-combined/share/dotnet"
    },
    {
      "extensionId": "ms-dotnettools.csdevkit",
      "path": "/nix/store/2l9vzmd8f4f77r9zxcldxipvkacw83wf-dotnet-wrapped-combined/share/dotnet"
    }
  ]
}
```
where I was trying to force the plugin to use the flake installed dotnet runtime, but no luck (I got warning initially saying that the .Net in the pointed location isn't valid and I can use allowInvalidPaths)

### Steps to reproduce

Run linked flake on an empty folder, it will install everything include vscode with the problematic plugins.

### Expected behaviour

C# plugins to pick up installed dotnet

### Screenshots

![Image](https://github.com/user-attachments/assets/00a23764-5880-43c2-b776-06f1c8cad8c0)

### Relevant log output
```console
2025-03-12 20:30:00.716 [info] Locating .NET runtime version 8.0.10
2025-03-12 20:30:00.716 [info] Unable to find extension target platform - no vsix manifest file exists at /nix/store/92nbbzlqyqx6alp2y9y1iryfyi3dixpw-vscode-extensions/share/vscode/extensions/ms-dotnettools.csharp/.vsixmanifest
2025-03-12 20:30:00.716 [info] Dotnet path: /nix/store/2l9vzmd8f4f77r9zxcldxipvkacw83wf-dotnet-wrapped-combined/share/dotnet
2025-03-12 20:30:00.716 [info] Activating C# + C# Dev Kit...
2025-03-12 20:30:00.929 [info] 

2025-03-12 20:30:00.997 [error] [stderr] You must install .NET to run this application.

App: /nix/store/7chq361krafhnl368kvm5jynlnrygi7z-vscode-extension-ms-dotnettools-csharp-2.63.32/share/vscode/extensions/ms-dotnettools.csharp/.roslyn/Microsoft.CodeAnalysis.LanguageServer
Architecture: x64
App host version: 8.0.12
.NET location: Not found

Learn more:
https://aka.ms/dotnet/app-launch-failed

Download the .NET runtime:
https://aka.ms/dotnet-core-applaunch?missing_runtime=true&arch=x64&rid=linux-x64&os=nixos.25.05&apphost_version=8.0.12

2025-03-12 20:30:00.997 [info] Language server process exited with 131
2025-03-12 20:30:01.001 [info] [Error - 20:30:00] Microsoft.CodeAnalysis.LanguageServer client: couldn't create connection to server.
2025-03-12 20:30:01.001 [info] Error: Language server process exited unexpectedly
	at ChildProcess.<anonymous> (/nix/store/7chq361krafhnl368kvm5jynlnrygi7z-vscode-extension-ms-dotnettools-csharp-2.63.32/share/vscode/extensions/ms-dotnettools.csharp/dist/extension.js:2:1184734)
	at ChildProcess.emit (node:events:530:35)
	at ChildProcess._handle.onexit (node:internal/child_process:293:12)
```
### Additional context

_No response_

### System metadata

vscodevim.vim
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.6, NixOS, 25.05 (Warbler), 25.05.20250309.e3e32b6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/g4ppspdl4fy7hnp4jgjl4ll03v7i08w3-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/389351
