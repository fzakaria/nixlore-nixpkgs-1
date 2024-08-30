From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `dotnetCorePackages.sdk_8_0` missing file/does not work with vscode c# devkit
Date: Fri, 30 Aug 2024 18:35:16 +0000
Message-ID: <338447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338447
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`dotnetCorePackages.sdk_8_0` breaks the vscode c# extension because `Wrapper.csproj` file is missing

### Steps To Reproduce
Steps to reproduce the behavior:
1. create a nix flake devShell with `dotnetCorePackages.sdk_8_0`
2. install c# extensions from nixpkgs
3. init a project with `dotnet new console`
4. try to start vscode, watch it fail with an error complaining about a missing file

### Expected behavior
It should not fail

### Screenshots
![image](https://github.com/user-attachments/assets/a1ac40fb-b20a-4084-ab9a-8c88359754cf)
![image](https://github.com/user-attachments/assets/981853fa-0185-4b9c-a9e0-426e2f6a7ac3)

### Additional context
My devshell
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    yafas.url = "github:UbiqueLambda/yafas";
  };

  outputs = {
    self, nixpkgs, yafas, ...
  }: yafas.allSystems nixpkgs ({ pkgs, system }: let
    dotnet_sdk = pkgs.dotnetCorePackages.sdk_8_0;
    dotnet_runtime = pkgs.dotnetCorePackages.runtime_8_0;
  in {
    devShells.default = pkgs.mkShell rec {
      buildInputs = with pkgs; [
        dotnet_sdk
        dotnet_runtime
        dotnetPackages.Nuget
        omnisharp-roslyn
        mono
        msbuild
      ];
      LD_LIBRARY_PATH = pkgs.lib.makeLibraryPath buildInputs;
      DOTNET_ROOT = "${dotnet_sdk}";
      DOTNET_CLI_TELEMETRY_OPTOUT = 1;
    };
  });
}
```
csproj file
```xml
<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <TargetFramework>net8.0</TargetFramework>
    <ImplicitUsings>enable</ImplicitUsings>
    <Nullable>enable</Nullable>
  </PropertyGroup>
</Project>
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.6, NixOS, 24.11 (Vicuna), 24.11.20240828.71e91c4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.0pre20240807_cfe66dbe`
 - nixpkgs: `/nix/store/887hpp8a2i99n9jjwcvz6qkhhhqsvzkg-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338447
