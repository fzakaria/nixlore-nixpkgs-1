From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] barebox: undrop & update code
Date: Sat, 04 Jul 2026 13:20:31 +0000
Message-ID: <416994.c4882141581@nixpkgs.nixlore.dev>
In-Reply-To: <416994@nixpkgs.nixlore.dev>
References: <416994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416994#issuecomment-4882141581
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Updated. Do you have a link to your usage or buildBarebox? If this doesn't work now it might be easier for me to reproduce and fix locally.

I tested, and it works for me, but here it is for posterity.

```
# Usage: nix-build test-barebox.nix

let
  pkgs = import /home/dev/src/nixpkgs {
    crossSystem = {
      config = "armv7l-unknown-linux-gnueabihf";
    };
  };
in
(pkgs.buildBarebox {
  defconfig = "rpi_defconfig";
  filesToInstall = [                                                                "images/barebox-raspberry-pi.img"                                             ];
  extraMeta.platforms = [ "armv7l-linux" ];
}).overrideAttrs (old: {
  env = (old.env or { }) // { ARCH = "arm"; };
})
```

(I'm actually testing a mvebu image, but that needs some binary blobs that aren't in barebox, so it's not easily reproducible for you.)
