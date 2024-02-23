From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: fix dotnet executables in darwin sandbox
Date: Fri, 23 Feb 2024 05:59:43 +0000
Message-ID: <290684.c1960773977@nixpkgs.nixlore.dev>
In-Reply-To: <290684@nixpkgs.nixlore.dev>
References: <290684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290684#issuecomment-1960773977
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode you don't happen to know anything about this error?

```
CSSM_ModuleLoad(): One or more parameters passed to a function were not valid.
```

I haven't got around to investigating it yet.  It gets printed to `stderr`, I assume when binaries from the sdk are executed.  It only happens in the sandbox.

It wasn't actually causing any noticeable problem, until I tried to build .net 9 preview 1.  Now there seem to be some things that fail simply due to the presence of output on stderr:

```
      /private/tmp/nix-build-dotnet-vmr-9.0.0-preview.1.drv-0/dotnet-9.0.0-preview.1.24080.9/.dotnet/sdk/9.0.100-previ
ew.1.24101.2/NuGet.RestoreEx.targets(19,5): error : CSSM_ModuleLoad(): One or more parameters passed to a function wer
e not valid. [/private/tmp/nix-build-dotnet-vmr-9.0.0-preview.1.drv-0/dotnet-9.0.0-preview.1.24080.9/src/source-build-
externals/artifacts/sb/src/src/MSBuildLocator/src/MSBuildLocator/Microsoft.Build.Locator.csproj]
```

:|
