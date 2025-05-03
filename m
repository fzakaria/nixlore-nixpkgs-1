From: "donottellmetonottellyou" <donottellmetonottellyou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnetCorePackages: ICU issues in several versions of NixOS
Date: Sat, 03 May 2025 15:48:10 +0000
Message-ID: <403945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403945
X-GitHub-Login: donottellmetonottellyou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

ICU "isn't installed" when trying to run dotnet packages.

Right now this completely breaks OmniSharp and probably a lot of other packages run using dotnet on 24.11, and possibly 25.05. As an example, [this flake is affected](https://github.com/Kromtec/LegendsViewer-Next/pull/42/commits/0913142006ed6a47dede82af0a4046b9496527dd), which shows that this issue is not specific to OmniSharp or 24.11.

### Steps to reproduce

On 24.11 (and certain versions of 25.05):
```bash
nix-shell -p omnisharp-roslyn --command OmniSharp
```
This will result in an error, posted below.

### Expected behaviour

Dotnet applications should run without crashing

### Screenshots

_No response_

### Relevant log output
```console
Process terminated. Couldn't find a valid ICU package installed on the system. Please install libicu (or icu-libs) using your package manager and try again. Alternatively you can set the configuration flag System.Globalization.Invariant to true if you want to run with no globalization support. Please see https://aka.ms/dotnet-missing-libicu for more information.
   at System.Environment.FailFast(System.String)
   at System.Globalization.GlobalizationMode+Settings..cctor()
   at System.Globalization.CultureData.CreateCultureWithInvariantData()
   at System.Globalization.CultureData.get_Invariant()
   at System.Globalization.TextInfo..cctor()
   at System.String.ToLowerInvariant()
   at System.Text.EncodingHelper.GetEncodingFromCharset()
   at System.ConsolePal.GetConsoleEncoding()
   at System.Console.get_OutputEncoding()
   at System.Console.CreateOutputWriter(System.IO.Stream)
   at System.Console.<get_Out>g__EnsureInitialized|26_0()
   at McMaster.Extensions.CommandLineUtils.PhysicalConsole.get_Out()
   at McMaster.Extensions.CommandLineUtils.CommandLineApplication..ctor(McMaster.Extensions.CommandLineUtils.CommandLineApplication, McMaster.Extensions.CommandLineUtils.HelpText.IHelpTextGenerator, McMaster.Extensions.CommandLineUtils.Abstractions.CommandLineContext)
   at McMaster.Extensions.CommandLineUtils.CommandLineApplication..ctor()
   at OmniSharp.CommandLineApplication..ctor()
   at OmniSharp.Stdio.StdioCommandLineApplication..ctor()
   at OmniSharp.Stdio.Driver.Program+<>c__DisplayClass0_0.<Main>b__0()
   at OmniSharp.HostHelpers.Start(System.Func`1<Int32>)
   at OmniSharp.Stdio.Driver.Program.Main(System.String[])
Aborted (core dumped)
```
### Additional context

This affects stable (24.11), but also may affect certain versions of 25.05.

I personally set my OmniSharp to nixos-unstable recently, and didn't have this issue with the newer version, so this was maybe fixed in a newer version of dotnet.

Possibly related to #398984 #393332
This may be relevant too: #301775

~~As a side note, the tests are probably broken for OmniSharp (and maybe the VSCode extension #398984 and godot-mono #393332), since it released in a completely unrunnable state to stable.~~ Since these packages use the system dotnet, they rely on the newest version of the dotnet runtime working correctly. Perhaps one (or several) well used dotnet package(s) that depend on the system dotnet runtime (and are used for debugging/language servers) should be tested against the latest release and trigger build failures, to guard against issues like this in the future?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.88, NixOS, 24.11 (Vicuna), 24.11.717586.3e362ce63e16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

Omnisharp
@corngood @ericdallo @gepbird @mdarocha @msiedlarek @GGG-KILLER

Dotnet
@corngood @js6pak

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
GitHub: https://github.com/NixOS/nixpkgs/issues/403945
