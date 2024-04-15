From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.clion: add missing dependencies
Date: Mon, 15 Apr 2024 12:10:37 +0000
Message-ID: <304223.c2056684279@nixpkgs.nixlore.dev>
In-Reply-To: <304223@nixpkgs.nixlore.dev>
References: <304223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304223#issuecomment-2056684279
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ReSharper engine isn't working very well, but this builds at least. The legacy engine seems alright.

```
/nix/store/4ngf4igp41ckys8jgrwf8aj43x6l8xip-clion-with-plugins-2024.1/clion/plugins/clion-radler/DotFiles/linux-x64/Rider.Backend --runtimeconfig /nix/store/4ngf4igp41ckys8jgrwf8aj43x6l8xip-clion-with-plugins-2024.1/clion/plugins/clion-radler/DotFiles/Rider.Backend.netcore.runtimeconfig.json --Port=41795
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
   at JetBrains.Util.Concurrency.JetThreadApartment.STAThread()
   at JetBrains.Rider.Backend.Product.RiderBackendProgram.Main()
```
