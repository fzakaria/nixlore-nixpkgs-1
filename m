From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scarab crashes on startup
Date: Tue, 01 Oct 2024 21:49:57 +0000
Message-ID: <345038.c2387138736@nixpkgs.nixlore.dev>
In-Reply-To: <345038@nixpkgs.nixlore.dev>
References: <345038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345038#issuecomment-2387138736
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this a bit.  I think the underlying problem is described by:

https://learn.microsoft.com/en-us/dotnet/core/compatibility/sdk/7.0/solution-level-output-no-longer-valid

```
Running phase: installPhase
Executing dotnetInstallHook
MSBuild version 17.3.4+a400405ba for .NET
  Scarab -> [...]/out/lib/scarab/
  Scarab.Tests -> [...]/out/lib/scarab/
```

Both projects are publishing to the same location.  Looking at the troublesome dll:

```
b75730d6c1ef5e0ca6d7f7a1a5ee540aee940836  ./source/Scarab/bin/Release/net6.0/Microsoft.Extensions.DependencyInjection.Abstractions.dll
b75730d6c1ef5e0ca6d7f7a1a5ee540aee940836  ./source/Scarab.Tests/bin/Release/net6.0/Microsoft.Extensions.DependencyInjection.Abstractions.dll
048893ee3be64754646fb8392cba3b7fc94bedb9  ./nuget.xoJbF3/fallback/microsoft.aspnetcore.app.runtime.linux-x64/6.0.33/runtimes/linux-x64/lib/net6.0/Microsoft.Extensions.DependencyInjection.Abstractions.dll
eb8284af6e36982b07941be818021ba1ebae89d2  ./nuget.xoJbF3/fallback/microsoft.aspnetcore.app.ref/6.0.33/ref/net6.0/Microsoft.Extensions.DependencyInjection.Abstractions.dll
453cfc5d9a9cb9c54ec38fef07d7bb3289484c7e  ./nuget.xoJbF3/fallback/coverlet.collector/1.3.0/build/netstandard1.0/Microsoft.Extensions.DependencyInjection.Abstractions.dll
9a2952589a19d650932e7c633577eb9afc04f959  ./nuget.xoJbF3/fallback/microsoft.extensions.dependencyinjection.abstractions/7.0.0/lib/net462/Microsoft.Extensions.DependencyInjection.Abstractions.dll
b75730d6c1ef5e0ca6d7f7a1a5ee540aee940836  ./nuget.xoJbF3/fallback/microsoft.extensions.dependencyinjection.abstractions/7.0.0/lib/net6.0/Microsoft.Extensions.DependencyInjection.Abstractions.dll
8880eb2a9d3ba942ae476c0fda723a5e2a0f1e0b  ./nuget.xoJbF3/fallback/microsoft.extensions.dependencyinjection.abstractions/7.0.0/lib/net7.0/Microsoft.Extensions.DependencyInjection.Abstractions.dll
5b5d234578bc0527373894a360a92cc3756bdae2  ./nuget.xoJbF3/fallback/microsoft.extensions.dependencyinjection.abstractions/7.0.0/lib/netstandard2.0/Microsoft.Extensions.DependencyInjection.Abstractions.dll
20c735abc2a391bd2010d3b134e59a5ced8343d8  ./nuget.xoJbF3/fallback/microsoft.extensions.dependencyinjection.abstractions/7.0.0/lib/netstandard2.1/Microsoft.Extensions.DependencyInjection.Abstractions.dll
453cfc5d9a9cb9c54ec38fef07d7bb3289484c7e  ./out/lib/scarab/Microsoft.Extensions.DependencyInjection.Abstractions.dll
```

The one that ends up in $out is the one from 'coverlet.collector', but there's likely some non-deterministic aspect to it.

I think this is probably the way to go:

```
diff --git a/pkgs/tools/games/scarab/default.nix b/pkgs/tools/games/scarab/default.nix
index 25ac92691e89..fdf70a7fff4e 100644
--- a/pkgs/tools/games/scarab/default.nix
+++ b/pkgs/tools/games/scarab/default.nix
@@ -22,7 +22,8 @@ buildDotnetModule rec {
   };
 
   nugetDeps = ./deps.nix;
-  projectFile = "Scarab.sln";
+  projectFile = "Scarab/Scarab.csproj";
+  testProjectFile = "Scarab.Tests/Scarab.Tests.csproj";
   executables = [ "Scarab" ];
 
   preConfigureNuGet = ''
@@ -47,6 +48,8 @@ buildDotnetModule rec {
     wrapGAppsHook3
   ];
 
+  doCheck = true;
+
   postFixup = ''
     # Icons for the desktop file
     icotool -x $src/Scarab/Assets/omegamaggotprime.ico
```

Tests are currently being built and published, but never run.  This will run them but not publish them.
