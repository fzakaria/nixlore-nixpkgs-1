From: "girlpunk" <girlpunk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rider: Couldn't find a valid ICU package installed on the system
Date: Wed, 07 May 2025 09:59:53 +0000
Message-ID: <404880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404880
X-GitHub-Login: girlpunk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After opening a dotnet solution in Rider, an error popup appears. The log file referenced in the popup shows the error and traceback below.

### Steps to reproduce

1. Install Rider by placing it in `environment.systemPackages` or `home.packages`
2. Open a solution
3. Observe the error popup, and the projects in the solution not loading

### Expected behaviour

The solution should open

### Screenshots

![Image](https://github.com/user-attachments/assets/b937a9c3-7454-4a8e-9b33-2cca78d023dd)

### Relevant log output

```console
/nix/store/rpyynscy9b12fi1cacahijgjay1fbm9y-rider-2025.1/rider/lib/ReSharperHost/linux-x64/Rider.Backend --runtimeconfig /nix/store/rpyynscy9b12fi1cacahijgjay1fbm9y-rider-2025.1/rider/lib/ReSharperHost/Rider.Backend.netcore.runtimeconfig.json --Port=36483 --enablecpp
Process terminated. Couldn't find a valid ICU package installed on the system. Please install libicu (or icu-libs) using your package manager and try again. Alternatively you can set the configuration flag System.Globalization.Invariant to true if you want to run with no globalization support. Please see https://aka.ms/dotnet-missing-libicu for more information.
   at System.Environment.FailFast(System.String)
   at System.Globalization.GlobalizationMode+Settings..cctor()
   at System.Globalization.CultureData.CreateCultureWithInvariantData()
   at System.Globalization.CultureData.get_Invariant()
   at System.Globalization.CultureInfo..cctor()
   at System.Globalization.CultureInfo.get_CurrentCulture()
   at System.String.StartsWith(System.String, System.StringComparison)
   at JetBrains.HabitatDetector.Impl.Linux.LinuxHelper.ConvertToLibC(System.String)
   at JetBrains.HabitatDetector.Impl.Linux.LinuxHelper.GetElfInfo(System.IO.Stream)
   at JetBrains.HabitatDetector.Impl.Linux.LinuxHelper.GetElfInfo(System.String)
   at JetBrains.HabitatDetector.Impl.Linux.LinuxHelper.GetElfInfo()
   at JetBrains.HabitatDetector.Impl.Helper..cctor()
   at JetBrains.HabitatDetector.HabitatInfo.get_ClrImplementation()
   at JetBrains.Util.PlatformUtil.get_IsRunningOnCore()
   at JetBrains.Util.PlatformUtil..cctor()
   at JetBrains.Util.PlatformUtil.get_IsRunningOnCore()
   at JetBrains.Util.ProcessorUtil.GetProcessorCountWithAffinityMask()
   at JetBrains.Util.Utils.StartupMeasurer..cctor()
   at JetBrains.Util.Utils.StartupMeasurer.StartRecording()
   at JetBrains.Rider.Backend.Product.RiderBackendProgram.Main()
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.4, NixOS, 24.11 (Vicuna), 24.11.20250502.bf3287d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, nixos-unstable"`
 - nixpkgs: `/nix/store/f2rpl7fcvv9r0rbbdhwcisr98s5925a5-source`

### Notify maintainers

@raphaelr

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
GitHub: https://github.com/NixOS/nixpkgs/issues/404880
