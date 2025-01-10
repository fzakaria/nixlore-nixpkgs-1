From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rockstarlang: init at 2.0.30
Date: Fri, 10 Jan 2025 21:31:43 +0000
Message-ID: <372755.c2584302739@nixpkgs.nixlore.dev>
In-Reply-To: <372755@nixpkgs.nixlore.dev>
References: <372755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372755#issuecomment-2584302739
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When executing the package
```sh
/nix/store/v64bkfnrnblnakg5mxnnlddxc6ypjjc9-rockstar-2.0.29/bin/rockstar
```
It fails with the following output
```txt
Process terminated. Couldn't find a valid ICU package installed on the system. Please install libicu (or icu-libs) using your package manager and try again. Alternatively you can set the configuration flag System.Globalization.Invariant to true if you want to run with no globalization support. Please see https://aka.ms/dotnet-missing-libicu for more information.
   at System.RuntimeExceptionHelpers.FailFast(String, Exception, String, RhFailFastReason, IntPtr, IntPtr) + 0x1e7
   at System.Globalization.GlobalizationMode.Settings..cctor() + 0xb7
   at System.Runtime.CompilerServices.ClassConstructorRunner.EnsureClassConstructorRun(StaticClassConstructionContext*) + 0xb3
   at System.Runtime.CompilerServices.ClassConstructorRunner.CheckStaticClassConstructionReturnNonGCStaticBase(StaticClassConstructionContext*, IntPtr) + 0x9
   at System.Globalization.CultureData.CreateCultureWithInvariantData() + 0x3e7
   at System.Globalization.CultureData.get_Invariant() + 0x16
   at System.Globalization.TextInfo..cctor() + 0x1c
   at System.Runtime.CompilerServices.ClassConstructorRunner.EnsureClassConstructorRun(StaticClassConstructionContext*) + 0xb3
   at System.Runtime.CompilerServices.ClassConstructorRunner.CheckStaticClassConstructionReturnGCStaticBase(StaticClassConstructionContext*, Object) + 0x9
   at System.Text.EncodingHelper.GetCharset() + 0x10d
   at System.Text.EncodingHelper.GetEncodingFromCharset() + 0x9
   at System.ConsolePal.GetConsoleEncoding() + 0x9
   at System.Console.get_OutputEncoding() + 0x41
   at System.Console.CreateOutputWriter(Stream) + 0x4a
   at System.Console.<get_Out>g__EnsureInitialized|26_0() + 0x3b
   at System.Console.WriteLine(String) + 0x10
   at Rockstar.Program.Main(String[] args) + 0x437
fish: Job 1, '/nix/store/v64bkfnrnblnakg5mxnn…' terminated by signal SIGABRT (Abandon)
```
In order to make it work, a `DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1` variable must be set
```sh
DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1 /nix/store/v64bkfnrnblnakg5mxnnlddxc6ypjjc9-rockstar-2.0.29/bin/rockstar
```
```txt
Rockstar v2.0.29 on linux-x64.
Type 'exit' to exit.
» Shout "it works"
it works
« "it works"
» exit
```
I tried many things, i didn't find a better solution
