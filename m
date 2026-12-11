From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: add withWorkloads support
Date: Fri, 11 Dec 2026 13:10:00 +0000
Message-ID: <498033.c7621517330@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033#issuecomment-7621517330
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave it another spin today, android build succeeds, but deployment fails with: 

```bash 
> dotnet build -c Debug -f net10.0-android -t:Run
  Determining projects to restore...
  All projects are up-to-date for restore.
  Mobile.App.Core -> /home/a/projectA/develop/src/Mobile.App/Mobile.App.Core/bin/Debug/net10.0/Mobile.App.Core.dll
  Mobile.App -> /home/a/projectA/develop/src/Mobile.App/Mobile.App/bin/Debug/net10.0-android/Mobile.App.dll
  Mobile.App.Core -> /home/a/projectA/develop/src/Mobile.App/Mobile.App.Core/bin/Debug/net10.0/Mobile.App.Core.dll
/nix/store/y34dd8k5ky9y0ykfvmzkqdra01fnav5a-dotnet-sdk-with-workloads-10.0.405/share/dotnet/packs/Microsoft.Android.Sdk.Linux/36.1.118/tools/Xamarin.Android.Common.Debugging.targets(333,5): error XA0129: Error deploying 'files/.__override__/x86_64/Mobile.App.dll'. [/home/a/projectA/develop/src/Mobile.App/Mobile.App/Mobile.App.csproj::TargetFramework=net10.0-android]
/nix/store/y34dd8k5ky9y0ykfvmzkqdra01fnav5a-dotnet-sdk-with-workloads-10.0.405/share/dotnet/packs/Microsoft.Android.Sdk.Linux/36.1.118/tools/Xamarin.Android.Common.Debugging.targets(333,5): error XA0129: Please set the 'EmbedAssembliesIntoApk' MSBuild property to 'true' to disable Fast Deployment in the Visual Studio project property pages, or edit the project file in a text editor. [/home/a/projectA/develop/src/Mobile.App/Mobile.App/Mobile.App.csproj::TargetFramework=net10.0-android]

Build FAILED.

/nix/store/y34dd8k5ky9y0ykfvmzkqdra01fnav5a-dotnet-sdk-with-workloads-10.0.405/share/dotnet/packs/Microsoft.Android.Sdk.Linux/36.1.118/tools/Xamarin.Android.Common.Debugging.targets(333,5): error XA0129: Error deploying 'files/.__override__/x86_64/Mobile.App.dll'. [/home/a/projectA/develop/src/Mobile.App/Mobile.App/Mobile.App.csproj::TargetFramework=net10.0-android]
/nix/store/y34dd8k5ky9y0ykfvmzkqdra01fnav5a-dotnet-sdk-with-workloads-10.0.405/share/dotnet/packs/Microsoft.Android.Sdk.Linux/36.1.118/tools/Xamarin.Android.Common.Debugging.targets(333,5): error XA0129: Please set the 'EmbedAssembliesIntoApk' MSBuild property to 'true' to disable Fast Deployment in the Visual Studio project property pages, or edit the project file in a text editor. [/home/a/projectA/develop/src/Mobile.App/Mobile.App/Mobile.App.csproj::TargetFramework=net10.0-android]
    0 Warning(s)
    1 Error(s)
```

Attached patch was vibe-coded to successfully workaround the issue: 
 
[0001-dotnet-sdk-keep-Android-interpreters-in-workload-packs.patch](https://github.com/user-attachments/files/36218919/0001-dotnet-sdk-keep-Android-interpreters-in-workload-packs.patch)
