From: "Andreas02-dev" <Andreas02-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dotnetCorePackages.sdk_8_0` missing file/does not work with vscode c# devkit
Date: Wed, 25 Sep 2024 11:29:16 +0000
Message-ID: <338447.c2373820939@nixpkgs.nixlore.dev>
In-Reply-To: <338447@nixpkgs.nixlore.dev>
References: <338447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338447#issuecomment-2373820939
X-GitHub-Login: Andreas02-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> ┌─ build-support/dotnet/dotnetenv  
> └─> pwd
> /home/nixos/Data/consoleapp/.direnv/flake-inputs/s6d8irfyp66lvy9kapbfp2ass36c8lfl-source/pkgs/build-support/dotnet/dotnetenv
> 
> ┌─ build-support/dotnet/dotnetenv  
> └─> tree
> .
> ├── build-solution.nix
> ├── default.nix
> ├── Wrapper
> │   ├── Wrapper
> │   │   ├── Properties
> │   │   │   └── AssemblyInfo.cs
> │   │   ├── Wrapper.cs.in
> │   │   └── Wrapper.csproj.in
> │   └── Wrapper.sln
> └── wrapper.nix
> 
> 4 directories, 7 files
> ```
>
> It seems to me like something is going wrong in [wrapper.nix](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/build-support/dotnet/dotnetenv/wrapper.nix). I'm not familiar with (any of) this myself, though..
>
> @kuznero @mdarocha , could one of you please look into this?

@griffi-gh

I have looked into this a bit more myself, and found what causes the issue and how to work around it.
To understand why `Wrapper.sln` and `Wrapper.csproj` are being opened, we need to look into the C# extension code (thankfully it's open-source).

As seen in [the extension code](https://github.com/dotnet/vscode-csharp/blob/5ed63ddbf81f534f4735fbea2aa36dd420c61c86/src/lsptoolshost/roslynLanguageServer.ts#L463), it just looks for `.sln` files in the workspace (and .direnv/flake-inputs/.....Wrapper.sln) is in the workspace. If there is just 1 `.sln` file found, it will auto-open the solution.

`Wrapper.sln` from `dotnetenv` is not meant to be used by the dotnet sdk, yet it is copied into the store and symlinked to the flake inputs of direnv. This is also why the templating from `Wrapper.csproj.in` to `Wrapper.csproj` with `sed` does not happen, `dotnetenv` is never actually built.

As can be seen in #234775 , `dotnetenv` is part of the legacy `buildDotnetPackage` support which is deprecated and slated for removal. When this is removed, the C# extension will *Just Work™* again.

In the meantime: simply add a `.sln` file for your project with `dotnet new sln` and add your project with `dotnet sln add <path-to-csproj-file>`, then open the command pallete and use `.NET: Open Solution` to open your project solution file instead of `Wrapper.sln`.
