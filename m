From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet-runtime: build failure
Date: Wed, 18 Jun 2025 17:27:16 +0000
Message-ID: <414786.c2985135596@nixpkgs.nixlore.dev>
In-Reply-To: <414786@nixpkgs.nixlore.dev>
References: <414786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414786#issuecomment-2985135596
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think the gcc flag (`-march=znver1` I presume) would cause issues with static linked libraries compiled with other flags?

It's possible stage 0 VMR is linking against binary blob libraries from the generic linux bootstrap packages.

Are you able to reproduce this in a dev shell?  It would require doing something like `dotnet develop nixpkgs#dotnetCorePackages.dotnet_8.stage0.vmr` and then `cd $NIX_BUILD_TOP && (set -e; genericBuild)`.

If you do that and it gets to the point of crossgen2 failing, you'll be able to re-run the command easily:

> /build/dotnet-8.0.16/src/runtime/artifacts/source-build/self/src/src/installer/pkg/sfx/Microsoft.NETCore.App/Microsoft.NETCore.App.Crossgen2.sfxproj(67,5): error MSB3073: The command "/build/dotnet-8.0.16/src/runtime/artifacts/source-build/self/src/artifacts/bin/crossgen2_publish/x64/Release/linux-x64/publish/crossgen2 /build/dotnet-8.0.16/src/runtime/artifacts/source-build/self/src/artifacts/bin/coreclr/linux.x64.Release/IL/System.Private.CoreLib.dll --out /build/dotnet-8.0.16/src/runtime/artifacts/source-build/self/src/artifacts/obj/Microsoft.NETCore.App.Crossgen2/Release/net8.0/linux-x64/S.P.C.tmp" exited with code 146.

You may also be able to use `--keep-failed` to re-run the failed command, but you'll obviously have to convert /build/.

Edit: I'm assuming stage 0 is failing.  That is `dotnetCorePackages.dotnet_8.stage0.vmr`, while stage 1 is `dotnetCorePackages.dotnet_8.vmr`.  The former is used to build the later.  I don't think I can tell which one it is from your log file.
