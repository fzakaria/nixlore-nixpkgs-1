From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Wed, 28 Aug 2024 14:22:50 +0000
Message-ID: <331150.c2315481863@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2315481863
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yep, that's [it](https://github.com/Nexus-Mods/NexusMods.App/commit/8c9015470ed4641a8e1b171b5916191507cb4bbf). The commit itself doesn't look suspicious to me, it just updates packages. So it must be some change inside Avalonia causing this.

I tried building with #336824 merged into this one ([branch](https://github.com/MattSturgeon/nixpkgs/tree/nexus-0.5.3-with-336824)), it ended up crashing because it couldn't find `libX11`:
```
00:00:01.149 [INFO] (NexusMods.App.Startup) Version: 0.5.3.0 Commit: (null)
00:00:01.303 [FATAL] (NexusMods.App.Startup) Exception crashed the application!|System.DllNotFoundException: Unable to load shared library 'libX11.so.6' or one of its dependencies. In order to help diagnose loading problems, consider using a tool like strace. If you're using glibc, consider setting the LD_DEBUG environment variable: 
/nix/store/7121s6hwwh6bpvk2w79965pl8salzv3n-nexusmods-app-0.5.3/lib/nexusmods-app/libX11.so.6: cannot open shared object file: No such file or directory
/nix/store/lqrrvpj6i2327xv81qv199spvdsa7g89-dotnet-runtime-8.0.7/shared/Microsoft.NETCore.App/8.0.7/libX11.so.6: cannot open shared object file: No such file or directory
/nix/store/7121s6hwwh6bpvk2w79965pl8salzv3n-nexusmods-app-0.5.3/lib/nexusmods-app/liblibX11.so.6: cannot open shared object file: No such file or directory
/nix/store/lqrrvpj6i2327xv81qv199spvdsa7g89-dotnet-runtime-8.0.7/shared/Microsoft.NETCore.App/8.0.7/liblibX11.so.6: cannot open shared object file: No such file or directory
/nix/store/7121s6hwwh6bpvk2w79965pl8salzv3n-nexusmods-app-0.5.3/lib/nexusmods-app/libX11.so.6.so: cannot open shared object file: No such file or directory
/nix/store/lqrrvpj6i2327xv81qv199spvdsa7g89-dotnet-runtime-8.0.7/shared/Microsoft.NETCore.App/8.0.7/libX11.so.6.so: cannot open shared object file: No such file or directory
/nix/store/7121s6hwwh6bpvk2w79965pl8salzv3n-nexusmods-app-0.5.3/lib/nexusmods-app/liblibX11.so.6.so: cannot open shared object file: No such file or directory
/nix/store/lqrrvpj6i2327xv81qv199spvdsa7g89-dotnet-runtime-8.0.7/shared/Microsoft.NETCore.App/8.0.7/liblibX11.so.6.so: cannot open shared object file: No such file or directory

   at Avalonia.X11.XLib.XInitThreads()
   at Avalonia.X11.AvaloniaX11Platform.Initialize(X11PlatformOptions options)
   at Avalonia.AvaloniaX11PlatformExtensions.<>c.<UseX11>b__0_0()
   at Avalonia.AppBuilder.SetupUnsafe()
   at Avalonia.AppBuilder.Setup()
   at Avalonia.AppBuilder.SetupWithLifetime(IApplicationLifetime lifetime)
   at Avalonia.ClassicDesktopStyleApplicationLifetimeExtensions.StartWithClassicDesktopLifetime(AppBuilder builder, String[] args, Action`1 lifetimeBuilder)
   at NexusMods.App.Startup.Main(IServiceProvider provider, String[] args) in /build/source/src/NexusMods.App/Startup.cs:line 56
00:00:01.306 [DEBUG] (Microsoft.Extensions.Hosting.Internal.Host) Hosting stopping
00:00:01.307 [INFO] (Microsoft.Hosting.Lifetime) Application is shutting down...
00:00:01.310 [INFO] (NexusMods.SingleProcess.CliServer) TCP listener was cancelled, stopping
00:00:01.319 [DEBUG] (Microsoft.Extensions.Hosting.Internal.Host) Hosting stopped
```
