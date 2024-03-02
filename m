From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-tray: 1.3.2 -> 1.3.2-unstable-2024-02-10
Date: Sat, 02 Mar 2024 02:37:16 +0000
Message-ID: <292692.c1974225470@nixpkgs.nixlore.dev>
In-Reply-To: <292692@nixpkgs.nixlore.dev>
References: <292692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292692#issuecomment-1974225470
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah for some reason the update breaks usage like this
```nix
{
  lib,
  symlinkJoin,
  spotify,
  makeBinaryWrapper,
  spotify-tray,
}:
symlinkJoin {
  name = "spotify";
  paths = [ spotify ];
  nativeBuildInputs = [ makeBinaryWrapper ];
  postBuild = ''
    rm $out/bin/spotify
    makeWrapper ${lib.getExe spotify-tray} $out/bin/spotify \
    --prefix PATH : ${lib.makeBinPath [ spotify ]}
  '';
}
```

spotify-tray won't exit when spotify does
