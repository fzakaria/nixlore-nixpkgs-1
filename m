From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet-runtime: build failure
Date: Mon, 30 Jun 2025 13:57:49 +0000
Message-ID: <414786.c3019274580@nixpkgs.nixlore.dev>
In-Reply-To: <414786@nixpkgs.nixlore.dev>
References: <414786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414786#issuecomment-3019274580
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think the gcc flag (`-march=znver1` I presume) would cause issues with static linked libraries compiled with other flags?

I'm not 100% sure, but I don't think this should be a problem, as it shouldn't affect the ABI, only the generated instructions.

> Are you able to reproduce this in a dev shell? It would require doing something like `dotnet develop nixpkgs#dotnetCorePackages.dotnet_8.stage0.vmr` and then `cd $NIX_BUILD_TOP && (set -e; genericBuild)`.

For some reason I couldn't reproduce this on my laptop, only on my build machine, in which it's not so easy to run a dev shell. I was able to do a build with `--keep-failed`, but in any case, I figured out what the problem was by carefully checking the build log.

> Edit: I'm assuming stage 0 is failing. That is `dotnetCorePackages.dotnet_8.stage0.vmr`, while stage 1 is `dotnetCorePackages.dotnet_8.vmr`. The former is used to build the later. I don't think I can tell which one it is from your log file.

Yes, stage 0 is failing indeed.

I think I figured out what the problem is, I believe this issue is an instance of https://github.com/dotnet/runtime/issues/109611.

Applying the patch in this PR should probably fix this issue: https://github.com/dotnet/runtime/pull/110554
