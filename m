From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: expose update.sh under generate-dotnet-sdk
Date: Mon, 12 May 2025 15:36:52 +0000
Message-ID: <405282.c2873058582@nixpkgs.nixlore.dev>
In-Reply-To: <405282@nixpkgs.nixlore.dev>
References: <405282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405282#issuecomment-2873058582
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so I've just noticed that apparently `buildDotnetSdk` is already exported in `dotnetCorePackages`.

So I ended up with something like this on my side to build the SDKs:
```nix
{ dotnetCorePackages }:
let
  # NOTE: to generate those files run:
  # nix run .#dotnet-update -- --sdk -o ./pkgs/dotnet/versions/9.0.203.nix 9.0.203
  files = builtins.attrNames (builtins.readDir ./versions);
in
(builtins.listToAttrs (
  builtins.map (
    f:
    let
      version = builtins.replaceStrings [ ".nix" ] [ "" ] f;
      name = "dotnet-sdk_${builtins.replaceStrings [ "." ] [ "_" ] version}";
    in
    {
      inherit name;
      value = (dotnetCorePackages.buildDotnetSdk ./versions/${f}).sdk;
    }
  ) files
))
```
Which is perfect for me.

What remains is - how to generate those `<version>.nix` input files. AFAIK one needs to use `update.sh` but it's not exposed.
I managed to produce something like this:
```nix
{
  pkgs,
  writeShellScript,
}:
writeShellScript "update-dotnet.sh" ''
  cd ${pkgs.path}
  exec ./pkgs/development/compilers/dotnet/update.sh "$@"
''
```
It works. I exposed it under `apps` in my flake and can run it using `nix run`. Not sure if there's a better way to get to this script, though. This seems hacky. When I run it more directly, it crashes and complains that I don't have a shell.nix/default.nix probably because it's supposed to be run from nixpkgs main dir.

So, unless I'm missing something, it seems like the function to build the SDK is exposed, but there is nothing "official" that allows users to actually generate the input file for this function. Am I right?

If this is true, then my TL;DR from this whole discussion would be - if possible `update.sh` should be exposed somehow similarly to `buildDotnetSdk`.
