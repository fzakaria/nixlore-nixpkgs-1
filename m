From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg always throws segmentation fault at conversion
Date: Mon, 04 Dec 2023 14:56:41 +0000
Message-ID: <271313.c1838820561@nixpkgs.nixlore.dev>
In-Reply-To: <271313@nixpkgs.nixlore.dev>
References: <271313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271313#issuecomment-1838820561
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DontEatOreo can you come up with a reproduction step? It seems ok for me with, eg,:

```shell
nix shell --expr 'let pkgs=(builtins.getFlake "github:nixos/nixpkgs/90dfce28595ed4fe097e703838b63bca16c385dc").legacyPackages.aarch64-darwin; in (pkgs.ffmpeg.override {x264 = pkgs.x264.overrideAttrs (old: {postPatch = old.postPatch + pkgs.lib.optionalString (pkgs.stdenv.isDarwin) "substituteInPlace Makefile --replace \'$(if $(STRIP), $(STRIP) -x $@)\' \'$(if $(STRIP), $(STRIP) -S $@)\'";});}) ' -c ffmpeg -f rawvideo -r 30 -s 1920x1080 -i /dev/zero -f h264 -y /dev/null
```
