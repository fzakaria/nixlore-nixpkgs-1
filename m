From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.6.3 -> 0.7.0
Date: Sun, 01 Dec 2024 02:10:04 +0000
Message-ID: <360174.rc1864704224@nixpkgs.nixlore.dev>
In-Reply-To: <360174.rc1863836650@nixpkgs.nixlore.dev>
References: <360174@nixpkgs.nixlore.dev> <360174.rc1863836650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360174#discussion_r1864704224
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -59,8 +59,14 @@ buildDotnetModule (finalAttrs: {
> [...]
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> -  dotnet-runtime = dotnetCorePackages.runtime_8_0;
> +  # TODO: remove SDK 8; StrawberryShake currently needs it
> +  dotnet-sdk =
> +    with dotnetCorePackages;
> +    combinePackages [
> +      sdk_8_0

I think @corngood's suggestion was to do:
```diff
   mapNuGetDependencies = true;
 
   # TODO: remove SDK 8; StrawberryShake currently needs it
   dotnet-sdk =
     with dotnetCorePackages;
     combinePackages [
       sdk_9_0
-      sdk_8_0
+      runtime_8_0
     ];
   dotnet-runtime = dotnetCorePackages.runtime_9_0;
 
   postPatch = ''
```
So that if the tool only needs .NET 8.0 to run, we don't pull the whole SDK unnecessarily.
