From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Wed, 21 Aug 2024 10:21:35 +0000
Message-ID: <331150.c2301695385@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2301695385
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to build, and I can run CLI commands such as `--help`. However I cannot launch the GUI.

I get no errors on stdout/stderr, however logs are printed to `~/.local/state/NexusMods.App/Logs/nexusmods.app.main.current.log`:

```
00:00:00.651 [FATAL] (NexusMods.App.Startup) Exception crashed the application!|Avalonia.Markup.Xaml.XamlLoadException:
  No precompiled XAML found for NexusMods.App.App, make sure to specify x:Class and include your XAML file as AvaloniaResource
   at Avalonia.Markup.Xaml.AvaloniaXamlLoader.Load(Object obj)
   at NexusMods.App.App.Initialize() in /build/source/src/NexusMods.App/App.axaml.cs:line 37
   at Avalonia.AppBuilder.SetupUnsafe()
   at Avalonia.AppBuilder.Setup()
   at Avalonia.AppBuilder.SetupWithLifetime(IApplicationLifetime lifetime)
   at Avalonia.ClassicDesktopStyleApplicationLifetimeExtensions.StartWithClassicDesktopLifetime(AppBuilder builder, String[] args, Action`1 lifetimeBuilder)
   at NexusMods.App.Startup.Main(IServiceProvider provider, String[] args) in /build/source/src/NexusMods.App/Startup.cs:line 56
00:00:00.652 [DEBUG] (Microsoft.Extensions.Hosting.Internal.Host) Hosting stopping
00:00:00.652 [INFO] (Microsoft.Hosting.Lifetime) Application is shutting down...
00:00:00.654 [INFO] (NexusMods.SingleProcess.CliServer) TCP listener was cancelled, stopping
00:00:00.657 [DEBUG] (Microsoft.Extensions.Hosting.Internal.Host) Hosting stopped
```
Full log: [nexusmods.app.main.current.log](https://github.com/user-attachments/files/16690116/nexusmods.app.main.current.log)

There's other errors in the log relating to XDG stuff, however the big issue seems to be GUI resources being missing:

> `No precompiled XAML found for NexusMods.App.App, make sure to specify x:Class and include your XAML file as AvaloniaResource`

I guess it could relate to not using the full sln here, however 0.4.1 seems to work fine even with that change... https://github.com/NixOS/nixpkgs/blob/74b8ededca4e5fd116fb3312ec4cf6b12d40a2f1/pkgs/by-name/ne/nexusmods-app/package.nix#L29-L35

cc @corngood @erri120 @Sewer56
