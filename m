From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: convert makeWrapperArgs to an array
Date: Sun, 23 Jun 2024 09:35:54 +0000
Message-ID: <320851.c2184919857@nixpkgs.nixlore.dev>
In-Reply-To: <320851@nixpkgs.nixlore.dev>
References: <320851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320851#issuecomment-2184919857
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, check phase for `nexusmods-app-unfree` seems to be flaky under high CPU load, e.g nixpkgs-review (perhaps some tests have timeouts?). A few retries and it builds fine. I’m not really sure if it’s related to both `nexusmods-app` and `nexusmods-app-unfree` or just the latter since it only pulls an unfree `_7zz` package and omits a filter for a single test (that I assume is using unfree functionality from `_7zz`).

---

Result of `nixpkgs-review --eval local --checkout commit pr 320851` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  75 packages built:

- ArchiSteamFarm
- alttpr-opentracker
- am2rlauncher
- audiobookshelf
- avalonia-ilspy
- azure-functions-core-tools
- beatsabermodmanager
- bicep
- boogie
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
- discordchatexporter-cli
- dotnet-outdated
- eventstore
- fable
- famistudio
- fantomas
- formula
- fsautocomplete
- galaxy-buds-client
- garnet
- git-credential-manager
- github-runner
- gitversion
- ilspycmd
- inklecate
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
- naps2
- nbxplorer
- netcoredbg
- networkminer
- nexusmods-app
- nexusmods-app-unfree
- omnisharp-roslyn
- openra
- opentabletdriver
- openutau
- osu-lazer
- pablodraw
- parabolic
- pbm
- pinta
- ps3-disc-dumper
- pupdate
- retrospy
- roslyn
- roslyn-ls
- ryujinx
- scarab
- slskd
- space-station-14-launcher
- technitium-dns-server
- tone
- torrentstream
- wasabibackend
- xivlauncher
