From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jetbrains Rider profiler fails to start
Date: Wed, 17 Apr 2024 11:28:59 +0000
Message-ID: <304769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304769
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Jetbrains Memory Profiler fails to start due to missing dependency

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run Rider
2. Open memory profiling tab

### Expected behavior
Plugin works

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/6060545/6c5b64ce-182d-4ffa-b866-db5d2c70268b)

### Additional context
The plugin uses avalonia under the hood, so adding following list of libraries to ldpath should do the trick (waiting for the update to finish to verify that):
```
with pkgs.xorg; [
        libGL
        libX11
        libXi
        zlib
        openssl
        libICE
        libSM
        fontconfig
        gtk3
       ]
```
Rider logs
```
10:46:46.897 |E| JetHostParametersCaller       | :1                 | Failed to initialize host with handler {myArgs={WindowManagementModelLink=JetBrains.Profilers.Rider_WindowManagement,ProcessReadinessModelLink=JetBrains.Profilers.Rider_ProcessReadinessModel,RiderAppModelLink=JetBrains.Profilers.Rider_RiderAppModel,BackendAppModelLink=JetBrains.Profilers.Rider_$JetBrains.Rider.Model.DotMemoryBackendModel_BackendAppModel,RiderActionModelLink=JetBrains.Profilers.Rider_RiderActionModel,BackendActionModelLink=JetBrains.Profilers.Rider_BackendActionModel,BackgroundTasksModelLink=JetBrains.Profilers.Rider_RiderBackgroundTaskModel,ForceGpu=True}}. Unable to load shared library 'libX11.so.6' or one of its dependencies. In order to help diagnose loading problems, consider using a tool like strace. If you're using glibc, consider setting the LD_DEBUG environment variable: /nix/store/r03qw1qyhrkpj2sgyr6m7s94rd6kdm6n-dotnet-sdk-7.0.405/shared/Microsoft.NETCore.App/7.0.15/libX11.so.6.so: cannot open shared object file: No such file or directory /nix/store/wcgc4bv0abhbrmiy0zzrp5ql9rfw0znf-rider-2023.3.3/rider/plugins/dotTrace.dotMemory/DotFiles/libX11.so.6.so: cannot open shared object file: No such file or directory /nix/store/r03qw1qyhrkpj2sgyr6m7s94rd6kdm6n-dotnet-sdk-7.0.405/shared/Microsoft.NETCore.App/7.0.15/liblibX11.so.6.so: cannot open shared object file: No such file or directory /nix/store/wcgc4bv0abhbrmiy0zzrp5ql9rfw0znf-rider-2023.3.3/rider/plugins/dotTrace.dotMemory/DotFiles/liblibX11.so.6.so: cannot open shared object file: No such file or directory /nix/store/r03qw1qyhrkpj2sgyr6m7s94rd6kdm6n-dotnet-sdk-7.0.405/shared/Microsoft.NETCore.App/7.0.15/libX11.so.6: cannot open shared object file: No such file or directory /nix/store/wcgc4bv0abhbrmiy0zzrp5ql9rfw0znf-rider-2023.3.3/rider/plugins/dotTrace.dotMemory/DotFiles/libX11.so.6: cannot open shared object file: No such file or directory /nix/store/r03qw1qyhrkpj2sgyr6m7s94rd6kdm6n-dotnet-sdk-7.0.405/shared/Microsoft.NETCore.App/7.0.15/liblibX11.so.6: cannot open shared object file: No such file or directory /nix/store/wcgc4bv0abhbrmiy0zzrp5ql9rfw0znf-rider-2023.3.3/rider/plugins/dotTrace.dotMemory/DotFiles/liblibX11.so.6: cannot open shared object file: No such file or directory

--- EXCEPTION #1/2 [DllNotFoundException]
Message = “
  Unable to load shared library 'libX11.so.6' or one of its dependencies. In order to help diagnose loading problems, consider using a tool like strace. If you're using glibc, consider setting the LD_DEBUG environment variable: 
  /nix/store/r03qw1qyhrkpj2sgyr6m7s94rd6kdm6n-dotnet-sdk-7.0.405/shared/Microsoft.NETCore.App/7.0.15/libX11.so.6.so: cannot open shared object file: No such file or directory
  /nix/store/wcgc4bv0abhbrmiy0zzrp5ql9rfw0znf-rider-2023.3.3/rider/plugins/dotTrace.dotMemory/DotFiles/libX11.so.6.so: cannot open shared object file: No such file or directory
  /nix/store/r03qw1qyhrkpj2sgyr6m7s94rd6kdm6n-dotnet-sdk-7.0.405/shared/Microsoft.NETCore.App/7.0.15/liblibX11.so.6.so: cannot open shared object file: No such file or directory
  /nix/store/wcgc4bv0abhbrmiy0zzrp5ql9rfw0znf-rider-2023.3.3/rider/plugins/dotTrace.dotMemory/DotFiles/liblibX11.so.6.so: cannot open shared object file: No such file or directory
  /nix/store/r03qw1qyhrkpj2sgyr6m7s94rd6kdm6n-dotnet-sdk-7.0.405/shared/Microsoft.NETCore.App/7.0.15/libX11.so.6: cannot open shared object file: No such file or directory
  /nix/store/wcgc4bv0abhbrmiy0zzrp5ql9rfw0znf-rider-2023.3.3/rider/plugins/dotTrace.dotMemory/DotFiles/libX11.so.6: cannot open shared object file: No such file or directory
  /nix/store/r03qw1qyhrkpj2sgyr6m7s94rd6kdm6n-dotnet-sdk-7.0.405/shared/Microsoft.NETCore.App/7.0.15/liblibX11.so.6: cannot open shared object file: No such file or directory
  /nix/store/wcgc4bv0abhbrmiy0zzrp5ql9rfw0znf-rider-2023.3.3/rider/plugins/dotTrace.dotMemory/DotFiles/liblibX11.so.6: cannot open shared object file: No such file or directory
”
ExceptionPath = Root.InnerException
ClassName = System.DllNotFoundException
Data.ThreadLocalDebugInfo = Environment::Create
HResult = COR_E_DLLNOTFOUND=80131524
Source = Avalonia.X11
TypeLoadResourceID = 0
StackTraceString = “
  at Avalonia.X11.XLib.XInitThreads()
     at Avalonia.X11.AvaloniaX11Platform.Initialize(X11PlatformOptions options) in Z:\BuildAgent\work\f8311b78ac51eb63\Avalonia\src\Avalonia.X11\X11Platform.cs:line 52
     at Avalonia.AvaloniaX11PlatformExtensions.<>c.<UseX11>b__0_0() in Z:\BuildAgent\work\f8311b78ac51eb63\Avalonia\src\Avalonia.X11\X11Platform.cs:line 347
     at Avalonia.AppBuilder.SetupUnsafe() in Z:\BuildAgent\work\f8311b78ac51eb63\Avalonia\src\Avalonia.Controls\AppBuilder.cs:line 315
     at Avalonia.AppBuilder.Setup() in Z:\BuildAgent\work\f8311b78ac51eb63\Avalonia\src\Avalonia.Controls\AppBuilder.cs:line 303
     at Avalonia.AppBuilder.SetupWithoutStarting() in Z:\BuildAgent\work\f8311b78ac51eb63\Avalonia\src\Avalonia.Controls\AppBuilder.cs:line 175
     at JetBrains.UI.Avalonia.Ide.Application.Rider.RiderAvaloniaInitAppFxHostMixin`1.InitHost(Lifetime lifetime) in InitHost.il:line IL_0139 mvid 31C3
     at JetBrains.Application.Environment.HostParameters.JetHostParametersCaller.InitHost(Lifetime lifetime) in InitHost.il:line IL_0057 mvid 5434
”

```
### Notify maintainers
@raphaelr

### Metadata
```console
└[~]> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.6, NixOS, 24.05 (Uakari), 24.05.20240301.141db4d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(a): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/a/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304769
