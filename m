From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg-full crashes due to illegal instruction on x86_64 CPU without avx
Date: Sat, 28 Dec 2024 20:06:15 +0000
Message-ID: <368440.c2564425690@nixpkgs.nixlore.dev>
In-Reply-To: <368440@nixpkgs.nixlore.dev>
References: <368440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368440#issuecomment-2564425690
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to confirm the previous analysis, `withLcevcdec=false` does indeed workaround the SIGILL:
```console
$ nix -L shell --impure --expr "let pkgs = import (fetchTarball "https://github.com/nixos/nixpkgs/archive/de1864217bfa9b5845f465e771e0ecb48b30e02d.tar.gz") { }; in (pkgs.ffmpeg-full.override {withLcevcdec=true;}).overrideAttrs {doCheck = false;}" -c ffmpeg -version
Illegal instruction (core dumped)

$ nix -L shell --impure --expr "let pkgs = import (fetchTarball "https://github.com/nixos/nixpkgs/archive/de1864217bfa9b5845f465e771e0ecb48b30e02d.tar.gz") { }; in (pkgs.ffmpeg-full.override {withLcevcdec=false;}).overrideAttrs {doCheck = false;}" -c ffmpeg -version
ffmpeg version 7.1 Copyright (c) 2000-2024 the FFmpeg developers
```
