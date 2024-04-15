From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Mon, 15 Apr 2024 12:21:04 +0000
Message-ID: <270372.c2056721955@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-2056721955
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice one. One nitpick... the nxm links are currently registered like so:
```shell
❯  cat ~/.local/share/applications/nexusmods-app-nxm.desktop                       
[Desktop Entry]
Name=NexusMods.App NXM Handler
Terminal=false
Type=Application
Path=/nix/store/dsrjmc2r89x67vznl7zq0hpj0b3z2f3r-nexus-mods-app-0.4/lib/nexus-mods-app
Exec=/nix/store/dsrjmc2r89x67vznl7zq0hpj0b3z2f3r-nexus-mods-app-0.4/lib/nexus-mods-app/NexusMods.App protocol-invoke --url %u
MimeType=x-scheme-handler/nxm
NoDisplay=true
```
That is an issue:
```shell
❯  /nix/store/dsrjmc2r89x67vznl7zq0hpj0b3z2f3r-nexus-mods-app-0.4/lib/nexus-mods-app/NexusMods.App protocol-invoke --url "nxm://oauth/callback?code=....&state=...."
You must install .NET to run this application.

App: /nix/store/dsrjmc2r89x67vznl7zq0hpj0b3z2f3r-nexus-mods-app-0.4/lib/nexus-mods-app/NexusMods.App
Architecture: x64
App host version: 8.0.3
.NET location: Not found

Learn more:
https://aka.ms/dotnet/app-launch-failed

Download the .NET runtime:
https://aka.ms/dotnet-core-applaunch?missing_runtime=true&arch=x64&rid=linux-x64&os=nixos.24.05&apphost_version=8.0.3
```
But it does work if I change to the executable in bin directory, like so:
```shell
/nix/store/dsrjmc2r89x67vznl7zq0hpj0b3z2f3r-nexus-mods-app-0.4/bin/NexusMods.App protocol-invoke --url "nxm://oauth/callback?code=....&state=...."
```
