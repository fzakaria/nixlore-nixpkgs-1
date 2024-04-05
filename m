From: "zlepper" <zlepper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow using `buildDotnetModule` without pulling in ICU
Date: Fri, 05 Apr 2024 09:11:13 +0000
Message-ID: <301775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301775
X-GitHub-Login: zlepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
By using `<InvariantGlobalization>true</InvariantGlobalization>` (See also https://github.com/dotnet/runtime/blob/main/docs/design/features/globalization-invariant-mode.md) in dotnet it is possible to build a dotnet package that doesn't depend on ICU at all. However right now `buildDotnetModule` always pulls in an ICU package.

### Steps to reproduce
1. Create a new web-api project `dotnet new webapi --name my-web-api`
2. Configure it to build using nix:
default.nix:
```
{ pkgs ? import <nixpkgs> {} }:

rec {
  my-web-api = import ./my-web-api.nix { inherit (pkgs) buildDotnetModule  dotnetCorePackages; };
}
```
my-web-api.nix:
```
{ buildDotnetModule, dotnetCorePackages }:

buildDotnetModule rec {
  pname = "my-web-api";
  version = "0.1";

  src=./.;
  projectFile = "./my-web-api/my-web-api.csproj";
  nugetDeps = ./deps.nix;

  dotnet-sdk = dotnetCorePackages.sdk_8_0;
  dotnet-runtime = dotnetCorePackages.aspnetcore_8_0;

  executables = ["my-web-api"];

  meta = {
     mainProgram = "my-web-api";
  };
}
```
3. Build it using nix: `nix-build -A my-web-api`
4. Check the dependencies: `nix-store -q --tree result`

At the time of writing that pulls in `/nix/store/ll4j87amkzhl3blhs39hl6qghdhzglsv-icu4c-73.2`.

This isn't a problem as such, but it adds about 40 MB to a resulting docker container afterwards:
![image](https://github.com/NixOS/nixpkgs/assets/1499810/a800a10f-0ea1-499a-910a-ee5ec00b57c1)

I believe it happens because of this line in the build-dotnet-module function: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L177

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.5742.219951b495fc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301775
