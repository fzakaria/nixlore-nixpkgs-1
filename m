From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: update dotnet 6/7/8 with april 2024 updates
Date: Tue, 16 Apr 2024 12:55:51 +0000
Message-ID: <304385.c2059027643@nixpkgs.nixlore.dev>
In-Reply-To: <304385@nixpkgs.nixlore.dev>
References: <304385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304385#issuecomment-2059027643
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh nice! You didn't, the method I was going for was just doing -p:TargetFramework=net8.0 since it'll run with the .NET 8 runtime there's no need to build the other TFMs.

This seems like a good change for another PR if you can make it work.

> I was having issues with running fetch-deps as it causes a native exception and the restore just dies without doing anything.

Strange.  I had no problem running `$(nix-build -A garnet.fetch-deps)`.  `fetch-deps` isn't run in a pure environment, so maybe it's something system specific?

I had it in mind to look into changing what it currently does:

```
      writeShellScript "fetch-${pname}-deps" ''
        set -euo pipefail

        export PATH="${lib.makeBinPath [ coreutils runtimeShellPackage dotnet-sdk (nuget-to-nix.override { inherit dotnet-sdk; }) ]}"
```

to something more like the VMR:

```
in writeScript "update-dotnet-vmr.sh" ''
  #! ${nix}/bin/nix-shell
  #! nix-shell -i ${runtimeShell} --pure ${drv}
  set -euo pipefail
```
