From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to run an empty Avalonia .NET app from source using `dotnet run`
Date: Mon, 21 Oct 2024 05:52:03 +0000
Message-ID: <350147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350147
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The app fails to start with
```
Unhandled exception. System.TypeInitializationException: The type initializer for 'SkiaSharp.SKImageInfo' threw an exception.
 ---> System.DllNotFoundException: Unable to load shared library 'libSkiaSharp' or one of its dependencies. In order to help diagnose loading problems, consider using a tool like strace. If you're using glibc, consider setting the LD_DEBUG environment variable: 
libfontconfig.so.1: cannot open shared object file: No such file or directory
/nix/store/857lb4p516avw491s8i5pzglwrki8n36-dotnet-sdk-8.0.300/shared/Microsoft.NETCore.App/8.0.5/libSkiaSharp.so: cannot open shared object file: No such file or directory
/home/X/Projects/Env/Forever/Viewer/bin/Debug/net8.0/libSkiaSharp.so: cannot open shared object file: No such file or directory
/home/X/Projects/Env/Forever/Viewer/bin/Debug/net8.0/runtimes/linux-x64/native/liblibSkiaSharp.so: cannot open shared object file: No such file or directory
/nix/store/857lb4p516avw491s8i5pzglwrki8n36-dotnet-sdk-8.0.300/shared/Microsoft.NETCore.App/8.0.5/liblibSkiaSharp.so: cannot open shared object file: No such file or directory
/home/X/Projects/Env/Forever/Viewer/bin/Debug/net8.0/liblibSkiaSharp.so: cannot open shared object file: No such file or directory
/home/X/Projects/Env/Forever/Viewer/bin/Debug/net8.0/runtimes/linux-x64/native/libSkiaSharp: cannot open shared object file: No such file or directory
/nix/store/857lb4p516avw491s8i5pzglwrki8n36-dotnet-sdk-8.0.300/shared/Microsoft.NETCore.App/8.0.5/libSkiaSharp: cannot open shared object file: No such file or directory
/home/X/Projects/Env/Forever/Viewer/bin/Debug/net8.0/libSkiaSharp: cannot open shared object file: No such file or directory
/home/X/Projects/Env/Forever/Viewer/bin/Debug/net8.0/runtimes/linux-x64/native/liblibSkiaSharp: cannot open shared object file: No such file or directory
/nix/store/857lb4p516avw491s8i5pzglwrki8n36-dotnet-sdk-8.0.300/shared/Microsoft.NETCore.App/8.0.5/liblibSkiaSharp: cannot open shared object file: No such file or directory
/home/X/Projects/Env/Forever/Viewer/bin/Debug/net8.0/liblibSkiaSharp: cannot open shared object file: No such file or directory

   at SkiaSharp.SkiaApi.sk_colortype_get_default_8888()
   at SkiaSharp.SKImageInfo..cctor()
   --- End of inner exception stack trace ---
   at Avalonia.Skia.PlatformRenderInterface..ctor(Nullable`1 maxResourceBytes)
   at Avalonia.Skia.SkiaPlatform.Initialize(SkiaOptions options)
   at Avalonia.SkiaApplicationExtensions.<>c.<UseSkia>b__0_0()
   at Avalonia.AppBuilder.SetupUnsafe()
   at Avalonia.AppBuilder.Setup()
   at Avalonia.AppBuilder.SetupWithLifetime(IApplicationLifetime lifetime)
   at Avalonia.ClassicDesktopStyleApplicationLifetimeExtensions.StartWithClassicDesktopLifetime(AppBuilder builder, String[] args, Action`1 lifetimeBuilder)
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. install `dotnetCorePackages.sdk_8_0`
2. `dotnet new install "Avalonia.Templates"`
3. `dotnet new avalonia.app -o MyApp`
4. in `MyApp/` do `dotnet run`

### Expected behavior
The app should start

### Additional context
The default template pulls [SkiaSharp.NativeAssets.Linux](https://www.nuget.org/packages/SkiaSharp.NativeAssets.Linux/) package, which has `libSkiaSharp.so`. It ends up in `bin/Debug/net8.0/runtimes/linux-x64/native/libSkiaSharp.so`, but can not be loaded.

Not quite sure what exactly is going on, as installing `fontconfig` NixOS package did not resolve the error at the top (libfontconfig.so.1: cannot open shared object file: No such file or directory). I suspect for a descent experience all native dependencies from NuGet need to be patched on download (might break building for other Linuxes) or on build (when `bin/Debug` is created).

EXTRA: the issue also reproduces with `dotnet publish` followed by `dotnet MyApp.dll` from `publish/` output directory.

### Notify maintainers
@kuznero @mdarocha

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.57, NixOS, 24.05 (Uakari), 24.05.5809.4eb33fe664af`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350147
