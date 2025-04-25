From: "sofiedotcafe" <sofiedotcafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stardrop: init at 1.2.1
Date: Fri, 25 Apr 2025 20:40:48 +0000
Message-ID: <350713.rc2060859430@nixpkgs.nixlore.dev>
In-Reply-To: <350713.rc1867745044@nixpkgs.nixlore.dev>
References: <350713@nixpkgs.nixlore.dev> <350713.rc1867745044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350713#discussion_r2060859430
X-GitHub-Login: sofiedotcafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stardrop/package.nix b/pkgs/by-name/st/stardrop/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +    patches = [ ./csproj-build.patch ];
> +
> +    projectFile = "Stardrop/Stardrop.csproj";
> +    executables = [ "Stardrop" ];
> +
> +    dotnet-sdk = dotnetCorePackages.sdk_7_0;
> +    dotnet-runtime = dotnetCorePackages.runtime_7_0;

I am currently in process of refactoring the project but the one that needs the biggest amount of work is Locator handling, which as based on the documentation has had these changes:

> # Locator
>
> The AvaloniaLocator is no longer available. Most services that were available via the locator now have alternative methods of access:
> 
> AssetLoader is a static class now with all of the old methods.
> IPlatformSettings was moved to TopLevel.PlatformSettings and Application.PlatformSettings. Note, it's always preferred to use settings of the specific top level (window) rather than global ones.
> IClipboard was moved to the TopLevel.Clipboard. Note, that Application.Clipboard was removed as well.
> PlatformHotkeyConfiguration was moved to the PlatformSettings.HotkeyConfiguration.
> 
> **Some applications were using the AvaloniaLocator as a general-purpose service locator. This was never an intended usage of AvaloniaLocator and those application should move to a service locator or DI container designed for the purpose, e.g. [Splat](https://www.reactiveui.net/docs/handbook/dependency-inversion/) or Microsoft.Extensions.DependencyInjection.**
