From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: add 10.0 preview.1 packages
Date: Tue, 04 Mar 2025 12:46:52 +0000
Message-ID: <385259.c2697456135@nixpkgs.nixlore.dev>
In-Reply-To: <385259@nixpkgs.nixlore.dev>
References: <385259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385259#issuecomment-2697456135
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found an interesting problem on darwin.  Due to this:

```
        substituteInPlace \
          src/runtime/src/installer/managed/Microsoft.NET.HostModel/HostModelUtils.cs \
      ''
      + lib.optionalString (lib.versionAtLeast version "10") "  src/runtime/src/installer/managed/Microsoft.NET.HostModel/Bundle/Codesign.cs \\\n"
      + lib.optionalString (lib.versionOlder version "10") "  src/sdk/src/Tasks/Microsoft.NET.Build.Tasks/targets/Microsoft.NET.Sdk.targets \\\n"
      + ''
          --replace-fail '/usr/bin/codesign' '${sigtool}/bin/codesign'
```

On dotnet 10, the path to `sigtool` is stored only in `Microsoft.NET.HostModel.dll`, in a C# string literal, which is not picked up by nix as a dependency.

@GGG-KILLER did you do anything in `patchcil` to help with this sort of thing?  I assume it could also be a problem when patching `DllImport`, or when patching C# in other places (e.g. `avalonia`).

There are various ways I can imagine fixing this:

- add a manual dependencies for this one case to `$out/nix-support`
- add a hook that searches CIL binaries for dependencies
- add a hook that searches for UTF-16 dependencies

First I'll have to do some research on how similar problems have been solved.

Edit: looks like it's more complicated than I though, e.g. the `avalonia` dependencies _do_ make it through as ASCII strings.  I'll have to figure out why.
