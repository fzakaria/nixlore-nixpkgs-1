From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: improve EOL evaluation errors
Date: Tue, 10 Dec 2024 15:15:29 +0000
Message-ID: <363439.c2531978551@nixpkgs.nixlore.dev>
In-Reply-To: <363439@nixpkgs.nixlore.dev>
References: <363439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363439#issuecomment-2531978551
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've updated it as discussed.  Here's a diff of the wrapped meta attrset:
```diff
2c2
<   available = false;
---
>   available = true;
4c4
<   description = ".NET SDK 6.0.428";
---
>   description = ".NET SDK 6.0.428 (wrapper)";
6,7c6
<   insecure = true;
<   knownVulnerabilities = [ "Dotnet SDK 6.0.428 is EOL, please use 8.0 (LTS) or 9.0 (Current)" ];
---
>   insecure = false;
38c37
<   name = "dotnet-sdk-6.0.428";
---
>   name = "dotnet-sdk-wrapped-6.0.428";
46,56c45
<   position = "/home/david/src/nixpkgs/pkgs/development/compilers/dotnet/build-dotnet.nix:212";
<   sourceProvenance = [
<     {
<       isSource = false;
<       shortName = "binaryBytecode";
<     }
<     {
<       isSource = false;
<       shortName = "binaryNativeCode";
<     }
<   ];
---
>   position = "/home/david/src/nixpkgs/pkgs/development/compilers/dotnet/wrapper.nix:28";
```
and a combinePackages meta:
```diff
64c53
<   description = ".NET SDK 9.0.101";
---
>   description = ".NET SDK 9.0.101 (wrapper) (combined) (wrapper)";
67d55
<   knownVulnerabilities = [ ];
98c86
<   name = "dotnet-sdk-9.0.101";
---
>   name = "dotnet-wrapped-combined";
106,116c94
<   position = "/home/david/src/nixpkgs/pkgs/development/compilers/dotnet/build-dotnet.nix:212";
<   sourceProvenance = [
<     {
<       isSource = false;
<       shortName = "binaryBytecode";
<     }
<     {
<       isSource = false;
<       shortName = "binaryNativeCode";
<     }
<   ];
---
>   position = "/home/david/src/nixpkgs/pkgs/development/compilers/dotnet/wrapper.nix:28";
```
>  (wrapper) (combined) (wrapper)

Yes, this is weird, but it is technically a wrapper around the combination of some wrappers.  It's also unlikely that a user will ever see the `meta` of the output of `combinePackages`.
