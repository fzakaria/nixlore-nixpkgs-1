From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_galaxy-buds-client_4.5.4_=E2=86=92_5.1.0?=
Date: Sat, 27 Apr 2024 21:42:07 +0000
Message-ID: <306670.c2081190082@nixpkgs.nixlore.dev>
In-Reply-To: <306670@nixpkgs.nixlore.dev>
References: <306670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306670#issuecomment-2081190082
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So updating the file `version` and the `hash` and then using `fetch-deps` (did not work for me but someone else in the NixOS contribution matrix room sent the deps.nix file to me after tweaking with it) did not work. We wound up with the error provided below. Do note that both of us are not well versed in dotnet and therefore I personally lack the necessary information required to resolve this issue.

So external help would be very much desired at this point! Apologies for the inconvenience everyone.

Credits: Ghpzin (NixOS Contribution room)
https://gist.github.com/ghpzin/0f54d6e4b5dd6c4dfdc3fb756baf019e
```
[23:39:53 INF] Using settings file at: /home/icy-thought/.local/share/GalaxyBudsClient/config.json
[23:39:54 DBG] BluetoothImpl: Using Linux.BluetoothService
[23:39:54 INF] IpcService: Service listening on the session bus
[23:39:54 ERR] Unhandled exception in main thread
System.ArgumentException: An item with the same key has already been added. Key: /i18n/cn.xaml
   at System.Collections.Generic.Dictionary`2.TryInsert(TKey key, TValue value, InsertionBehavior behavior)
   at System.Collections.Generic.Dictionary`2.Add(TKey key, TValue value)
   at System.Linq.Enumerable.ToDictionary[TSource,TKey,TElement](List`1 source, Func`2 keySelector, Func`2 elementSelector, IEqualityComparer`1 comparer)
   at Avalonia.Platform.Internal.AssemblyDescriptor..ctor(Assembly assembly)
   at Avalonia.Platform.StandardAssetLoader..ctor(IAssemblyDescriptorResolver resolver, Assembly assembly)
   at Avalonia.Platform.StandardAssetLoader..ctor(Assembly assembly)
   at Avalonia.Platform.StandardRuntimePlatformServices.Register(Assembly assembly)
   at Avalonia.AppBuilder.<UseStandardRuntimePlatformSubsystem>b__63_0()
   at Avalonia.AppBuilder.SetupUnsafe()
   at Avalonia.AppBuilder.Setup()
   at Avalonia.AppBuilder.SetupWithLifetime(IApplicationLifetime lifetime)
   at Avalonia.ClassicDesktopStyleApplicationLifetimeExtensions.StartWithClassicDesktopLifetime(AppBuilder builder, String[] args, ShutdownMode shutdownMode)
   at GalaxyBudsClient.Program.Main(String[] args) in /build/source/GalaxyBudsClient/Program.cs:line 75
