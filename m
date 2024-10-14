From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesen: init at 2.0.0-unstable-2024-12-25
Date: Mon, 14 Oct 2024 20:16:40 +0000
Message-ID: <301666.c2412124324@nixpkgs.nixlore.dev>
In-Reply-To: <301666@nixpkgs.nixlore.dev>
References: <301666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301666#issuecomment-2412124324
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting a problem when starting up the program, and i don't know where else to ask...
>
> When trying to start the program, the following gets printed out and the program crashes:
>
> ```
> Unhandled exception. System.ArgumentException: An item with the same key has already been added. Key: /Assets/NesIcon.png
>    at System.Collections.Generic.Dictionary`2.TryInsert(TKey key, TValue value, InsertionBehavior behavior)
>    at System.Collections.Generic.Dictionary`2.Add(TKey key, TValue value)
>    at System.Linq.Enumerable.ToDictionary[TSource,TKey,TElement](List`1 source, Func`2 keySelector, Func`2 elementSelector, IEqualityComparer`1 comparer)
>    at Avalonia.Platform.Internal.AssemblyDescriptor..ctor(Assembly assembly)
>    at Avalonia.Platform.StandardAssetLoader..ctor(IAssemblyDescriptorResolver resolver, Assembly assembly)
>    at Avalonia.Platform.StandardAssetLoader..ctor(Assembly assembly)
>    at Avalonia.Platform.StandardRuntimePlatformServices.Register(Assembly assembly)
>    at Avalonia.AppBuilder.<UseStandardRuntimePlatformSubsystem>b__68_0()
>    at Avalonia.AppBuilder.SetupUnsafe()
>    at Avalonia.AppBuilder.Setup()
>    at Avalonia.AppBuilder.SetupWithLifetime(IApplicationLifetime lifetime)
>    at Avalonia.ClassicDesktopStyleApplicationLifetimeExtensions.StartWithClassicDesktopLifetime(AppBuilder builder, String[] args, ShutdownMode shutdownMode)
>    at Mesen.Program.Main(String[] args) in /build/source/UI/Program.cs:line 58
> Aborted (core dumped)
> ```
>
> I really need this to work as this is the only program pvsneslib supports for its debug files...
>
> EDIT: I'm using the following to enter a nix shell with Mesen on the path:
>
> ```
> {pkgs ? import <nixpkgs>{}, ...}:
> let
> mesen = pkgs.callPackage ./mesen.nix {};
> in
> pkgs.mkShell{
>   packages = [mesen];
> }
> ```
You shouldn't be using your own `<nixpkgs>`, since it's missing crucial fixes for the AvaloniaUI ecosystem.

I advise you update your `<nixpkgs>` channel to a more recent version
or that you replace the `<nixpkgs>` expression with `(builtins.fetchTarball { url = "https://github.com/TomaSajt/nixpkgs/archive/mesen2.tar.gz"; sha256 = ""; })`

This way you can even just write `pkgs.mesen` instead of using `callPackage` with a copy of the .nix file

Or if you don't need it in a shell.nix file, you could just do
```
nix-shell -I nixpkgs=https://github.com/TomaSajt/nixpkgs/archive/mesen2.tar.gz -p mesen
```
