From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling dotnet does not work
Date: Wed, 28 Feb 2024 01:48:57 +0000
Message-ID: <291773.c1968040624@nixpkgs.nixlore.dev>
In-Reply-To: <291773@nixpkgs.nixlore.dev>
References: <291773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291773#issuecomment-1968040624
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This actually does seem to work for me:

```
with import ./. {
  crossSystem = "aarch64-linux";
};
buildDotnetModule {
  name = "dotnet-sdk-smoke-test";
  nugetDeps = emptyDirectory;
  dotnet-sdk = buildPackages.dotnet-sdk;
  dotnet-runtime = dotnet-runtime;
  unpackPhase = ''
    runHook preUnpack
    dotnet new nugetconfig
    dotnet new console -n test -o .
    runHook postUnpack
  '';
}
```

Note that even if rewrite this to be called with `callPackage`, I have to specify `buildPackages.dotnet-sdk`.  I think `buildDotnetModule` is probably doing some stuff that's incompatible with splicing.
