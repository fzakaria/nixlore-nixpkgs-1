From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 22 Aug 2024 19:14:59 +0000
Message-ID: <331150.c2305460338@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2305460338
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sewer56 I'm looking at the build logs currently, and it seems like it's processing the XAML files:
```
/build/source/src/NexusMods.App.UI/Controls/Spine/Buttons/Download/SpineDownloadButtonView.axaml.cs(18,13): warning CS0618: 'ReactiveUiExtensions.BindToUi<TValue, TTarget, TTValue>(IObservable<TValue>, TTarget?, Expression<Func<TTarget, TTValue?>>, object?, IBindingTypeConverter?)' is obsolete: 'This should not be used anymore. See UI Coding Conventions for more details.' [/build/source/src/NexusMods.App.UI/NexusMods.App.UI.csproj]
/build/source/src/NexusMods.App.UI/Controls/Spine/Buttons/Download/SpineDownloadButtonView.axaml.cs(31,13): warning CS0618: 'ReactiveUiExtensions.BindToUi<TValue, TTarget, TTValue>(IObservable<TValue>, TTarget?, Expression<Func<TTarget, TTValue?>>, object?, IBindingTypeConverter?)' is obsolete: 'This should not be used anymore. See UI Coding Conventions for more details.' [/build/source/src/NexusMods.App.UI/NexusMods.App.UI.csproj]
/build/source/src/NexusMods.App.UI/Controls/Spine/Buttons/Download/SpineDownloadButtonView.axaml.cs(37,13): warning CS0618: 'ReactiveUiExtensions.BindToUi<TValue, TTarget, TTValue>(IObservable<TValue>, TTarget?, Expression<Func<TTarget, TTValue?>>, object?, IBindingTypeConverter?)' is obsolete: 'This should not be used anymore. See UI Coding Conventions for more details.' [/build/source/src/NexusMods.App.UI/NexusMods.App.UI.csproj]
/build/source/src/NexusMods.App.UI/Controls/Spine/Buttons/Download/SpineDownloadButtonView.axaml.cs(42,13): warning CS0618: 'ReactiveUiExtensions.BindToUi<TValue, TTarget, TTValue>(IObservable<TValue>, TTarget?, Expression<Func<TTarget, TTValue?>>, object?, IBindingTypeConverter?)' is obsolete: 'This should not be used anymore. See UI Coding Conventions for more details.' [/build/source/src/NexusMods.App.UI/NexusMods.App.UI.csproj]
```
I've also found the following line in the build logs but it seems unrelated:
```
  dotnet "/nix/store/2919w4fqxh6yr201p30z2q2y12g4iliv-nexusmods-app-0.5.3-nuget-deps/share/nuget/packages/flatsharp.compiler/7.6.0/tools/net8.0/FlatSharp.Compiler.dll" --input "Serializers/DiskStateTreeSchema.fbs" --includes "" --output obj/Release/net8.0/ --nullable-warnings true
```
This is the full log if anyone would like to take a look at it: https://gist.github.com/GGG-KILLER/1cd7370246aa02b6bc27eefc694543d0

I also don't get any errors when running the program but the UI still doesn't show up:
![image](https://github.com/user-attachments/assets/7d3d3cbc-4434-4997-848e-77383928953a)
