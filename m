From: "CorruptComputer" <CorruptComputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.vscode-extensions.ms-dotnettools.csharp: "command 'csdevkit.openSolution' not found"
Date: Wed, 23 Apr 2025 15:36:05 +0000
Message-ID: <401157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401157
X-GitHub-Login: CorruptComputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

I have the following config added:
```
systemPackages = with pkgs; [
  (vscode-with-extensions.override {
      vscodeExtensions = with vscode-extensions; [
        ms-dotnettools.csharp
        ms-dotnettools.vscode-dotnet-runtime
        ms-dotnettools.csdevkit
        ms-dotnettools.vscodeintellicode-csharp
      ] ++ vscode-utils.extensionsFromVscodeMarketplace [
        # To get sha256: nix-prefetch-url https://marketplace.visualstudio.com/_apis/public/gallery/publishers/[publisher]/vsextensions/[name]/[version]/vspackage
        {
            name = "vscode-entity-framework";
            publisher = "richardwillis";
            version = "0.0.20";
            sha256 = "0karaxnaalhr08n7dyc89wr5i3y9jxa5nfiyqcxdg4ws0p3zcsbk";
        }
        {
            name = "vscode-avalonia";
            publisher = "avaloniateam";
            version = "0.0.32";
            sha256 = "1vrsnq7v0p508c077g62yy2h9l8dqgad5929nnyqiys3bcx5ksnq";
        }
      ];
  })
];
```
However I am unable to open solutions in vscode due to the pkgs.vscode-extensions.ms-dotnettools.csharp failing to load:
```
2025-04-21 21:22:00.068 [error] Activating extension ms-dotnettools.csharp failed due to an error:
2025-04-21 21:22:00.069 [error] Error: Version 2.2.3 of the .NET Install Tool (ms-dotnettools.vscode-dotnet-runtime) was not found, C# will not activate.
	at /nix/store/igyqc0cisbwz6zj15fb6xl74ljilas2a-vscode-extension-ms-dotnettools-csharp-2.61.28/share/vscode/extensions/ms-dotnettools.csharp/dist/extension.js:2:1205715
	at Generator.next (<anonymous>)
	at s (/nix/store/igyqc0cisbwz6zj15fb6xl74ljilas2a-vscode-extension-ms-dotnettools-csharp-2.61.28/share/vscode/extensions/ms-dotnettools.csharp/dist/extension.js:2:1204371)
2025-04-21 21:22:00.073 [info] Eager extensions activated
```
This extension is installed, however vscode only shows it at version 2.1.1. The versions packaged in Nix here are incompatible with each other so this does not work.

### Steps to reproduce

1. Add that to your configuration.nix
2. Run `sudo nixos-rebuild boot`
3. Reboot, selecting the new entry
4. Open vscode, try to open a solution
5. See error message: "command 'csdevkit.openSolution' not found"
6. Check output window for 'Extension Host', see in log:
```
2025-04-21 21:22:00.068 [error] Activating extension ms-dotnettools.csharp failed due to an error:
2025-04-21 21:22:00.069 [error] Error: Version 2.2.3 of the .NET Install Tool (ms-dotnettools.vscode-dotnet-runtime) was not found, C# will not activate.
	at /nix/store/igyqc0cisbwz6zj15fb6xl74ljilas2a-vscode-extension-ms-dotnettools-csharp-2.61.28/share/vscode/extensions/ms-dotnettools.csharp/dist/extension.js:2:1205715
	at Generator.next (<anonymous>)
	at s (/nix/store/igyqc0cisbwz6zj15fb6xl74ljilas2a-vscode-extension-ms-dotnettools-csharp-2.61.28/share/vscode/extensions/ms-dotnettools.csharp/dist/extension.js:2:1204371)
2025-04-21 21:22:00.073 [info] Eager extensions activated
```
### Expected behaviour

The extensions should be packaged with compatible versions and work.

### Screenshots

_No response_

### Relevant log output
```console
2025-04-21 21:22:00.068 [error] Activating extension ms-dotnettools.csharp failed due to an error:
2025-04-21 21:22:00.069 [error] Error: Version 2.2.3 of the .NET Install Tool (ms-dotnettools.vscode-dotnet-runtime) was not found, C# will not activate.
	at /nix/store/igyqc0cisbwz6zj15fb6xl74ljilas2a-vscode-extension-ms-dotnettools-csharp-2.61.28/share/vscode/extensions/ms-dotnettools.csharp/dist/extension.js:2:1205715
	at Generator.next (<anonymous>)
	at s (/nix/store/igyqc0cisbwz6zj15fb6xl74ljilas2a-vscode-extension-ms-dotnettools-csharp-2.61.28/share/vscode/extensions/ms-dotnettools.csharp/dist/extension.js:2:1204371)
2025-04-21 21:22:00.073 [info] Eager extensions activated
```
### Additional context

_No response_

### System metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2, NixOS, 24.11 (Vicuna), 24.11.717196.9684b53175fc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
### Notify maintainers

@magnouvean
@GGG-KILLER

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
GitHub: https://github.com/NixOS/nixpkgs/issues/401157
