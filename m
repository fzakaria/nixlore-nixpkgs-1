From: "tanordheim" <tanordheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Fri, 04 Jul 2025 07:53:24 +0000
Message-ID: <419026.c3034879811@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-3034879811
X-GitHub-Login: tanordheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2025.1.4 also fails on my aarch64 system (see https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-3031266695), I can see this error in the Rider backend logs:

```
/nix/store/9mkdry3qvkz2j00yvazmikppr9ciczia-rider-2025.1.4/rider/lib/ReSharperHost/linux-arm64/Rider.Backend --runtimeconfig /nix/store/9mkdry3qvkz2j00yvazmikppr9ciczia-rider-2025.1.4/rider/lib/ReSharperHost/Rider.Backend.netcore.runtimeconfig.json --Port=37935 --enablecpp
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

The Rider version in nixpkgs unstable (2025.1.2) works just fine.
