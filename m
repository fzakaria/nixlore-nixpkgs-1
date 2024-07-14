From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: strip signature files from NuGet
Date: Sun, 14 Jul 2024 22:53:56 +0000
Message-ID: <326785.c2227508816@nixpkgs.nixlore.dev>
In-Reply-To: <326785@nixpkgs.nixlore.dev>
References: <326785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326785#issuecomment-2227508816
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr --checkout commit 326785` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- naps2

  90 packages built:

- ArchiSteamFarm
- am2rlauncher
- avalonia-ilspy
- beatsabermodmanager
- bicep
- boogie (dotnetPackages.Boogie)
- btcpayserver
- btcpayserver-altcoins
- cavalier
- celeste64
- certdump
- csharp-ls
- csharpier
- csharprepl
- cyclonedx-cli
- dafny
- denaro
- depotdownloader
- dotnet-outdated
- dotnetCorePackages.dotnet_8.aspnetcore
- dotnetCorePackages.dotnet_8.runtime
- dotnetCorePackages.dotnet_8.sdk
- dotnetCorePackages.dotnet_8.sdk.artifacts
- dotnetCorePackages.dotnet_8.sdk.packages
- dotnetCorePackages.dotnet_8.vmr
- dotnetCorePackages.dotnet_9.aspnetcore
- dotnetCorePackages.dotnet_9.runtime
- dotnetCorePackages.dotnet_9.sdk
- dotnetCorePackages.dotnet_9.sdk.artifacts
- dotnetCorePackages.dotnet_9.sdk.packages
- dotnetCorePackages.dotnet_9.vmr
- fable
- famistudio
- fantomas
- formula
- fsautocomplete
- galaxy-buds-client
- garnet
- gh-gei
- git-credential-manager
- github-runner
- gitversion
- godot3-mono
- godot3-mono-debug-server
- godot3-mono-export-templates
- godot3-mono-headless
- godot3-mono-headless.dev
- godot3-mono-headless.man
- godot3-mono-server
- godot3-mono.dev
- godot3-mono.man
- ilspycmd
- jackett
- jellyfin
- kavita
- knossosnet
- libation
- lubelogger
- lumafly
- marksman
- mqttmultimeter
- msbuild
- nbxplorer
- netcoredbg
- networkminer
- nexusmods-app
- nexusmods-app-unfree
- omnisharp-roslyn
- opentabletdriver
- openutau
- pablodraw
- parabolic
- pbm
- pinta
- pupdate
- python311Packages.clr-loader
- python311Packages.clr-loader.dist
- python312Packages.clr-loader
- python312Packages.clr-loader.dist
- retrospy
- roslyn
- roslyn-ls
- ryujinx
- scarab
- slskd
- sonarr
- technitium-dns-server
- tests.dotnet.structured-attrs.no-structured-attrs
- tone
- torrentstream

---

Note: this change essentially doubles disk usage for rebuilds, had to restart nixpkgs-review because I ended up running out of filesystem space.

Just a thought (not asking to implement this in the PR) — perhaps we can add an option to run `zip` in `postFetch` to avoid building multiple derivations for newly generated `deps.nix` (I don’t think we can use `postFetch` now without invalidating existing hashes)?
E.g.
```nix
fetchNuGet {
  pname = "protobuf-net";
  version = "3.2.16";
  hash = "…";
  deleteSignatureInPostFetch = true;
}
```
