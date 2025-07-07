From: "martinfarnan" <martinfarnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: picoscope: fails to open Fatal Unhandled Exception
Date: Mon, 07 Jul 2025 23:49:35 +0000
Message-ID: <423343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423343
X-GitHub-Login: martinfarnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I have an old picoscope (model 3206B).  According to the picoscope linux page it is supported (Ubuntu 22.05)  (https://www.picotech.com/downloads/linux) .

I have install the package picoscope on nixos expecting it to work, but it fails to start with an unhandled exception error (see below)

b) It does work if I use 'steam-run picoscope'

Steam-run creates a FHS environment with 'everything', but I have not figured out which library is missing from the basic install.

c) Once running under the steam-run environment my picoscope is 'detected' but says it is unsupported.  (this  is a second issue... so might need another bug report ?)

Debug steps so far....

I used nix develop and built the package. I also tried a distrobox ubuntu environment to see what it installs. The main difference seems to be that the libraries that support the actual hardware do not seem to be installed on the nixos version (i.e not all files needed from the pool at  https://labs.picotech.com/rc/picoscope7/debian/pool/main/ are installed.

Conclusions so far...
1. There is a dependency missing which is solved using 'steam-run' but I have not yet determined what it might be...It might be more clear to the packaging team based on the log below ?

2. The package 'picoscope' does not seem to install any of the drivers (e.g. libps3000.so* is not in the package when I do nix develop) Are the drivers listed at https://labs.picotech.com/rc/picoscope7/debian/pool/main/libp/ installed ?

I also get many errors similar to "(PicoScope.GTK:107408): GLib-CRITICAL **: 00:11:45.440: Source ID 104 was not found when attempting to remove it" when it is running under steam-run, however suspect this is 'normal'... (i.e. not a nixos problem but an issue in the package itself)

### Steps to reproduce

$ export NIXPKGS_ALLOW_UNFREE=1 ; nix-shell -p picoscope
$ picoscope

Will give the initial error

### Expected behaviour

I was hoping that 'nix-shell -p picoscope' would work with my Picoscope 3206B unit.

### Screenshots

https://github.com/user-attachments/assets/6af995ed-af7b-4661-a371-911d47dfb104

### Relevant log output
```console
    ~/picoscope ❯ picoscope                                                                                                                                                                                                                                                 3   00:39:25

(PicoScope.GTK:116526): Gtk-CRITICAL **: 00:39:33.479: gtk_main_quit: assertion 'main_loops != NULL' failed
[ERROR] FATAL UNHANDLED EXCEPTION: System.Reflection.TargetInvocationException: Exception has been thrown by the target of an invocation. ---> System.Reflection.TargetInvocationException: Exception has been thrown by the target of an invocation. ---> System.DllNotFoundException: picocv assembly:<unknown assembly> type:<unknown type> member:(null)
  at (wrapper managed-to-native) Pico.Interop.OpenCV.Imports.InspectData(intptr,int,int&,int&,int&)
  at Pico.Interop.OpenCV.PicoCV.PcvImage.InspectData (System.Byte[] data, System.Int32& width, System.Int32& heigth, System.Int32& channels) [0x00014] in <b9014e6253eb4d45a7356be98d2c9dca>:0
  at Pico.Interop.Common.Drawing.PicoCVImageFactory.FromResourceId (System.String id) [0x00031] in <7eff59b6342e49c88eada7b600f43832>:0
  at Pico.Services.Themes.ThemedIcon`1[TImage]..ctor (System.String maskResourceId) [0x0004b] in <4662867fd5dc424bafa3b48fb8ebaf37>:0
  at Pico.Services.Themes.UpDownIcon`1[TImage]..ctor (System.String maskResourceId) [0x00000] in <4662867fd5dc424bafa3b48fb8ebaf37>:0
  at PSV.qg..ctor (System.String blj) [0x00000] in <da0059e2fa994a16939a2e862452c2c7>:0
  at PSV.qh.CreateThemedIcon (System.String resourceId) [0x00000] in <da0059e2fa994a16939a2e862452c2c7>:0
  at Pico.Services.Themes.ThemedIconProvider`2[TIcon,TImage].GetImage (System.String maskResourceId, Pico.Services.Themes.ThemedIconState state, System.Nullable`1[T] color) [0x00053] in <4662867fd5dc424bafa3b48fb8ebaf37>:0
  at PSV.yf.aa (System.String eue, Pico.Services.Themes.ThemedIconState euf) [0x00000] in <da0059e2fa994a16939a2e862452c2c7>:0
  at PSV.yl.ab () [0x0009b] in <da0059e2fa994a16939a2e862452c2c7>:0
  at PSV.yl.a (System.Int32 dki, System.Int32 dkj) [0x000b6] in <da0059e2fa994a16939a2e862452c2c7>:0
  at PSV.yl..ctor (System.Action`1[T] dkc, System.Action`1[T] dkd, System.String dke, System.Boolean dkf, System.Int32 dkg, System.Int32 dkh) [0x00087] in <da0059e2fa994a16939a2e862452c2c7>:0
  at PSV.yf..ctor (System.String dil, System.Boolean dim, System.Int32 din, System.Int32 dio) [0x00000] in <da0059e2fa994a16939a2e862452c2c7>:0
  at PSV.yf..ctor (System.String dis, System.Int32 dit, System.Int32 diu) [0x00008] in <da0059e2fa994a16939a2e862452c2c7>:0
  at PSV.xc..ctor (Gtk.Widget dbc, System.Windows.Input.ICommand dbd, System.Windows.Input.ICommand dbe, System.Int32 dbf, System.Int32 dbg, System.Boolean dbh, System.Boolean dbi) [0x00027] in <da0059e2fa994a16939a2e862452c2c7>:0
  at PSV.dh.a () [0x002e0] in <da0059e2fa994a16939a2e862452c2c7>:0
  at PSV.dh..ctor (Pico.ViewModels.Toolbars.TimebaseToolbarViewModel pn) [0x0005a] in <da0059e2fa994a16939a2e862452c2c7>:0
  at (wrapper managed-to-native) System.Reflection.RuntimeConstructorInfo.InternalInvoke(System.Reflection.RuntimeConstructorInfo,object,object[],System.Exception&)
  at System.Reflection.RuntimeConstructorInfo.InternalInvoke (System.Object obj, System.Object[] parameters, System.Boolean wrapExceptions) [0x00005] in <194546ea95d54df791a771d762b0eb4d>:0
   --- End of inner exception stack trace ---
  at System.Reflection.RuntimeConstructorInfo.InternalInvoke (System.Object obj, System.Object[] parameters, System.Boolean wrapExceptions) [0x0001a] in <194546ea95d54df791a771d762b0eb4d>:0
  at System.Reflection.RuntimeConstructorInfo.DoInvoke (System.Object obj, System.Reflection.BindingFlags invokeAttr, System.Reflection.Binder binder, System.Object[] parameters, System.Globalization.CultureInfo culture) [0x00086] in <194546ea95d54df791a771d762b0eb4d>:0
  at System.Reflection.RuntimeConstructorInfo.Invoke (System.Reflection.BindingFlags invokeAttr, System.Reflection.Binder binder, System.Object[] parameters, System.Globalization.CultureInfo culture) [0x00000] in <194546ea95d54df791a771d762b0eb4d>:0
  at System.RuntimeType.CreateInstanceImpl (System.Reflection.BindingFlags bindingAttr, System.Reflection.Binder binder, System.Object[] args, System.Globalization.CultureInfo culture, System.Object[] activationAttributes, System.Threading.StackCrawlMark& stackMark) [0x0022b] in <194546ea95d54df791a771d762b0eb4d>:0
  at System.Activator.CreateInstance (System.Type type, System.Reflection.BindingFlags bindingAttr, System.Reflection.Binder binder, System.Object[] args, System.Globalization.CultureInfo culture, System.Object[] activationAttributes) [0x0009c] in <194546ea95d54df791a771d762b0eb4d>:0
  at System.Activator.CreateInstance (System.Type type, System.Object[] args) [0x00000] in <194546ea95d54df791a771d762b0eb4d>:0
  at Pico.MVVM.ViewLocation.ViewLocator+a.a () [0x00002] in <c11794cd522b4fac8c3e589c4136e93f>:0
  at Pico.MVVM.ViewLocation.ViewLocator.CreateView (System.Type viewModelType, System.Object[] pObjects) [0x00212] in <c11794cd522b4fac8c3e589c4136e93f>:0
  at PSV.di..ctor (Pico.ViewModels.Toolbars.ToolbarTrayViewModel ql) [0x0011c] in <da0059e2fa994a16939a2e862452c2c7>:0
  at (wrapper managed-to-native) System.Reflection.RuntimeConstructorInfo.InternalInvoke(System.Reflection.RuntimeConstructorInfo,object,object[],System.Exception&)
  at System.Reflection.RuntimeConstructorInfo.InternalInvoke (System.Object obj, System.Object[] parameters, System.Boolean wrapExceptions) [0x00005] in <194546ea95d54df791a771d762b0eb4d>:0
   --- End of inner exception stack trace ---
  at System.Reflection.RuntimeConstructorInfo.InternalInvoke (System.Object obj, System.Object[] parameters, System.Boolean wrapExceptions) [0x0001a] in <194546ea95d54df791a771d762b0eb4d>:0
  at System.Reflection.RuntimeConstructorInfo.DoInvoke (System.Object obj, System.Reflection.BindingFlags invokeAttr, System.Reflection.Binder binder, System.Object[] parameters, System.Globalization.CultureInfo culture) [0x00086] in <194546ea95d54df791a771d762b0eb4d>:0
  at System.Reflection.RuntimeConstructorInfo.Invoke (System.Reflection.BindingFlags invokeAttr, System.Reflection.Binder binder, System.Object[] parameters, System.Globalization.CultureInfo culture) [0x00000] in <194546ea95d54df791a771d762b0eb4d>:0
  at System.RuntimeType.CreateInstanceImpl (System.Reflection.BindingFlags bindingAttr, System.Reflection.Binder binder, System.Object[] args, System.Globalization.CultureInfo culture, System.Object[] activationAttributes, System.Threading.StackCrawlMark& stackMark) [0x0022b] in <194546ea95d54df791a771d762b0eb4d>:0
  at System.Activator.CreateInstance (System.Type type, System.Reflection.BindingFlags bindingAttr, System.Reflection.Binder binder, System.Object[] args, System.Globalization.CultureInfo culture, System.Object[] activationAttributes) [0x0009c] in <194546ea95d54df791a771d762b0eb4d>:0
  at System.Activator.CreateInstance (System.Type type, System.Object[] args) [0x00000] in <194546ea95d54df791a771d762b0eb4d>:0
  at Pico.MVVM.ViewLocation.ViewLocator+a.a () [0x00002] in <c11794cd522b4fac8c3e589c4136e93f>:0
  at Pico.MVVM.ViewLocation.ViewLocator.CreateView (System.Type viewModelType, System.Object[] pObjects) [0x00212] in <c11794cd522b4fac8c3e589c4136e93f>:0
  at Pico.MVVM.GTK.ViewLocation.ViewLocatorExtensions.CreateWidget[TViewModel] (Pico.MVVM.ViewLocation.IViewLocator vl, TViewModel vm) [0x0001d] in <da9a8e4f90544284b9a20b498964301c>:0
  at PSV.pe.j () [0x005b0] in <da0059e2fa994a16939a2e862452c2c7>:0
  at PSV.pe..ctor (Pico.ViewModels.MainWindow.MainWindowViewModel bgc) [0x001df] in <da0059e2fa994a16939a2e862452c2c7>:0
  at PSV.g.f (System.String l) [0x00131] in <da0059e2fa994a16939a2e862452c2c7>:0
  at PSV.g.b (System.String[] i) [0x000af] in <da0059e2fa994a16939a2e862452c2c7>:0
  at PSV.g.Main (System.String[] args) [0x00078] in <da0059e2fa994a16939a2e862452c2c7>:0
```
### Additional context

I had a quick look to AUR to see what they were doing. There are a lot more packages for picoscope.

https://aur.archlinux.org/packages?O=0&SeB=nd&K=PicoScope&outdated=&SB=p&SO=d&PP=50&submit=Go

### System metadata

    ~ ❯ nix-shell -p nix-info --run "nix-info -m"                               3   00:35:16
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.35, NixOS, 25.05 (Warbler), 25.05.20250702.34627c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/yh0dan2v55rgkkyssjlfds1qvr9m057d-source`

### Notify maintainers

@wirew0rm @roelvandijk @Lucus16

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423343
