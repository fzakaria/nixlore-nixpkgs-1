From: "miguelpduarte" <miguelpduarte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: automatic-ripping-machine
Date: Mon, 30 Mar 2026 09:14:10 +0000
Message-ID: <370710.c4153480588@nixpkgs.nixlore.dev>
In-Reply-To: <370710@nixpkgs.nixlore.dev>
References: <370710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370710#issuecomment-4153480588
X-GitHub-Login: miguelpduarte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone finding this in "the future", I managed to get it to work with this (after a lot of shenangians with `fstab` rules that did not fully resolve the issue since `arm` could not run `mount` due to the error of `"mount: /run/arm/dev/sr0: must be superuser to use mount."`):

```nix
    systemd.mounts = [
      {
        what = "/dev/sr0";
        where = "/run/arm/dev/sr0";
        type = "udf,iso9660";
        options = "ro,defaults,users,utf8,iocharset=utf8,nofail,x-systemd.automount";
        wantedBy = ["arm@sr0.service"];
      }
    ];
```

Maybe it can be upstreamed into @xieve 's ARM nix module? This is still specifying the mounts individually for each drive (as per upstream ARM docs) but it looks like it should be possible to "generalize".
