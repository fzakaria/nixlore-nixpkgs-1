From: "cdo256" <cdo256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_agda_2.7.0.1_=E2=86=92_2.8.0-rc3?=
Date: Thu, 26 Jun 2025 21:32:35 +0000
Message-ID: <417293.c3010197597@nixpkgs.nixlore.dev>
In-Reply-To: <417293@nixpkgs.nixlore.dev>
References: <417293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417293#issuecomment-3010197597
X-GitHub-Login: cdo256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a  [pair](https://github.com/cdo256/1lab/blob/flake/support/nix/haskell-packages.nix) of [overlays](https://github.com/cdo256/1lab/blob/flake/support/nix/agda-overlay.nix) (based off 1Lab) that lets me use the latest Agda, though I haven't tried it with tests. Note also that #7818 required setting `Agda_datadir` to work around the data directory defaulting to the non-existent home directory:

```nix
          buildPhase = ''
            runHook preBuild
            mkdir ./datadir
            Agda_datadir=./datadir agda ${oldAttrs.everythingFile} ${includePathArgs}
            rm ${oldAttrs.everythingFile}
            rm ${superAgda.lib.interfaceFile superAgda.agda.version oldAttrs.everythingFile}
            runHook postBuild
          '';
```
