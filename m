From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.ms-dotnettools.csharp: debugging does not start in vscode for dotnet console application
Date: Fri, 02 May 2025 22:34:35 +0000
Message-ID: <398984.c2848224434@nixpkgs.nixlore.dev>
In-Reply-To: <398984@nixpkgs.nixlore.dev>
References: <398984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398984#issuecomment-2848224434
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Okay, after doing some more checking, I finally decided to do the simplest idea of all: run `Microsoft.VisualStudio.Code.Server`~~

~~Seems like the issue is not missing ICU and OpenSSL libraries, but instead that it cannot find a dependency, apparently:~~
```
$ /nix/store/q7n2sgjjh19clnwa2430l83qzlv5lbbz-vscode-extension-ms-dotnettools-csdevkit-1.16.6/share/vscode/extensions/ms-dotnettools.csdevkit/components/vs-green-server/platforms/linux-x64/node_modules/@microsoft/visualstudio-server.linux-x64/Microsoft.VisualStudio.Code.Server
Unhandled exception. System.IO.FileNotFoundException: Could not load file or assembly 'System.CommandLine, Version=2.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35'. The system cannot find the file specified.

File name: 'System.CommandLine, Version=2.0.0.0, Culture=neutral, PublicKeyToken=31bf3856ad364e35'
   at Microsoft.VisualStudio.Server.ServiceBroker.Program.BuildCommandLine
   at Microsoft.VisualStudio.Server.ServiceBroker.Program.Main(String[] args)
   at Microsoft.VisualStudio.Server.ServiceBroker.Program.<Main>(String[] args)
[1]    22120 IOT instruction (core dumped)                                                                                                                                                                                             
```
~~Could be a packaging issue or something else, will try to dig further and figure out.~~

Edit: Nevermind, this is csdevkit, not csharp, my bad. 🤦🏽

After running `vsdbg` it does indeed complain about missing ICU:
```console
$ /nix/store/zkp4g05r66h4z08n2ghpbz1sz4wwdgxj-vscode-extension-ms-dotnettools-csharp-2.69.25/share/vscode/extensions/ms-dotnettools.csharp/.debugger/vsdbg
Process terminated. Couldn't find a valid ICU package installed on the system. Please install libicu (or icu-libs) using your package manager and try again. Alternatively you can set the configuration flag System.Globalization.Invariant to true if you want to run with no globalization support. Please see https://aka.ms/dotnet-missing-libicu for more information.
   at System.Environment.FailFast(System.String)
   at System.Globalization.GlobalizationMode+Settings..cctor()
   at System.Globalization.CultureData.CreateCultureWithInvariantData()
   at System.Globalization.CultureData.get_Invariant()
   at System.Globalization.CultureInfo..cctor()
   at System.Globalization.NumberFormatInfo.get_InvariantInfo()
   at System.Reflection.AssemblyNameParser.ParseVersion(System.String)
   at System.Reflection.AssemblyNameParser.Parse()
   at System.Reflection.AssemblyName.ParseAsAssemblySpec(Char*, Void*)
[1]    24266 IOT instruction (core dumped
```
However, weirdly enough, ICU *is* in its path:
```console
$ patchelf --print-rpath /nix/store/zkp4g05r66h4z08n2ghpbz1sz4wwdgxj-vscode-extension-ms-dotnettools-csharp-2.69.25/share/vscode/extensions/ms-dotnettools.csharp/.debugger/vsdbg | sed 's/:/\n/g'
/nix/store/954l60hahqvr0hbs7ww6lmgkxvk8akdf-openssl-3.4.1/lib
/nix/store/qgij2wczc4vx1rhwf911mv491dx1n65i-icu4c-76.1/lib
/nix/store/hdpaa4dyfak99algfwlpdxxhawqymxjf-libz-1.2.8.2025.03.07/lib
/nix/store/zkp4g05r66h4z08n2ghpbz1sz4wwdgxj-vscode-extension-ms-dotnettools-csharp-2.69.25/share/vscode/extensions/ms-dotnettools.csharp/.debugger
/nix/store/ik84lbv5jvjm1xxvdl8mhg52ry3xycvm-gcc-14-20241116-lib/lib
/nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib
```
so I'm not sure how it is trying to open ICU. ~~I'll check to see using `strace`.~~

After checking with `strace`, it seems like it is not respecting RPATH for some reason:
```console
$ strace ....
openat(AT_FDCWD, "/nix/store/mmbfvspzbswz8jj857iny2n98dygallk-pipewire-1.4.1-jack/lib/libicuuc.so.85", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/id29wx2vp10d5xi6wzsykd4rb9ssaikx-gcc-14-20241116-libgcc/lib/libicuuc.so.85", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/ik84lbv5jvjm1xxvdl8mhg52ry3xycvm-gcc-14-20241116-lib/lib/libicuuc.so.85", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libicuuc.so.85", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/m2047a1xwgblgkrnbxz0yilkaqfrbf2b-xgcc-14-20241116-libgcc/lib/libicuuc.so.85", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```
