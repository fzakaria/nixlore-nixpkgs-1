From: "PAI5REECHO" <PAI5REECHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] davinci-resolve: fix desktop item, fix mainProgram for studio variant
Date: Sun, 07 Jan 2024 00:42:42 +0000
Message-ID: <278164.c1879896426@nixpkgs.nixlore.dev>
In-Reply-To: <278164@nixpkgs.nixlore.dev>
References: <278164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278164#issuecomment-1879896426
X-GitHub-Login: PAI5REECHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should try to be consistent with what's in the Debian package and include the additional entries (aside from `DaVinciResolveInstaller.desktop`):
```console
$ find /nix/store/*-davinci-resolve-studio-18.6.4/ -iname '*.desktop' -exec basename '{}' \;
davinci-resolve.desktop
DaVinciResolve.desktop
DaVinciResolveCaptureLogs.desktop
DaVinciControlPanelsSetup.desktop
blackmagicraw-player.desktop
DaVinciResolveInstaller.desktop
DaVinciRemoteMonitoring.desktop
blackmagicraw-speedtest.desktop
```

Maybe it makes more sense to copy the original entries and patch them instead.
