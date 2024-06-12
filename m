From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cavalier Don't work as expected
Date: Wed, 12 Jun 2024 19:57:04 +0000
Message-ID: <319369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319369
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Cavalier app does not seem to work. When I install it through configuration.nix and the same if I install it through nix-shell -p. I also tried adding libGL and dotnet, but nothing.

### Steps To Reproduce
```bash
# install cavalier
nix-shell -p cavalier libGL
```
```bash
[AURA] Listening to commands.
UnhandledException - unhandled exception: System.DllNotFoundException: Unable to load shared library 'libGL.so.1' or one of its dependencies. In order to help diagnose loading problems, consider using a tool like strace. If you're using glibc, consider setting the LD_DEBUG environment variable: 
/nix/store/46rvnkdnbsgj47cgkjx904hymbrw987x-cavalier-2024.1.0/lib/cavalier/libGL.so.1: cannot open shared object file: No such file or directory
/nix/store/wzpmhmjxv1rvh8z8zlliga2yql1y5ax8-dotnet-runtime-8.0.6/shared/Microsoft.NETCore.App/8.0.6/libGL.so.1: cannot open shared object file: No such file or directory
/nix/store/46rvnkdnbsgj47cgkjx904hymbrw987x-cavalier-2024.1.0/lib/cavalier/liblibGL.so.1: cannot open shared object file: No such file or directory
/nix/store/wzpmhmjxv1rvh8z8zlliga2yql1y5ax8-dotnet-runtime-8.0.6/shared/Microsoft.NETCore.App/8.0.6/liblibGL.so.1: cannot open shared object file: No such file or directory
/nix/store/46rvnkdnbsgj47cgkjx904hymbrw987x-cavalier-2024.1.0/lib/cavalier/libGL.so.1.so: cannot open shared object file: No such file or directory
/nix/store/wzpmhmjxv1rvh8z8zlliga2yql1y5ax8-dotnet-runtime-8.0.6/shared/Microsoft.NETCore.App/8.0.6/libGL.so.1.so: cannot open shared object file: No such file or directory
/nix/store/46rvnkdnbsgj47cgkjx904hymbrw987x-cavalier-2024.1.0/lib/cavalier/liblibGL.so.1.so: cannot open shared object file: No such file or directory
/nix/store/wzpmhmjxv1rvh8z8zlliga2yql1y5ax8-dotnet-runtime-8.0.6/shared/Microsoft.NETCore.App/8.0.6/liblibGL.so.1.so: cannot open shared object file: No such file or directory

   at NickvisionCavalier.GNOME.Views.DrawingView.glClear(UInt32 mask)
   at NickvisionCavalier.GNOME.Views.DrawingView.OnRender(GLArea sender, RenderSignalArgs e) in /build/source/NickvisionCavalier.GNOME/Views/DrawingView.cs:line 203
   at GObject.ReturningSignal`3.<>c__DisplayClass11_0.<Connect>b__0(Value returnValue, Value[] parameters)
   at GObject.Closure.InternalCallback(IntPtr closure, IntPtr returnValuePtr, UInt32 nParamValues, ValueData[] paramValuesData, IntPtr invocationHint, IntPtr userData)

```
### Notify maintainers

@zendo

### Metadata
```bash
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3, NixOS, 24.11 (Vicuña), 24.11.20240607.051f920`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/3dr5pyja36lvvrszhzffww1jwyrx6i09-source`
```
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319369
