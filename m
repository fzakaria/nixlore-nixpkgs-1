From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.6.3 -> 0.7.0
Date: Sun, 01 Dec 2024 02:17:06 +0000
Message-ID: <360174.rc1864705471@nixpkgs.nixlore.dev>
In-Reply-To: <360174.rc1863836650@nixpkgs.nixlore.dev>
References: <360174@nixpkgs.nixlore.dev> <360174.rc1863836650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360174#discussion_r1864705471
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

> Q: do both the sdk and the runtime get installed or is one only used for building the derivation?

Usually the SDK is only used if you need to build a package or if your package is also a tool that's part of the SDK.
The SDK contains the runtime as part of it, it is a pack of the build tools, reference assemblies, runtime for both .NET and ASP.NET Core and possibly more.

If you only need to run an already compiled program then use either the runtime or aspnetcore variants as they don't include unnecessary things.

In this case, @corngood suggested that you try to use the runtime for 8.0 because if it's used for an external tool and not to build the application itself, it *might* not be needed, but the application needs .NET 9.0's SDK to be built so that one's a necessity.
