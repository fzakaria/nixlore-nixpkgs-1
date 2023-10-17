From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erofs-utils 1.7 is broken
Date: Tue, 17 Oct 2023 14:42:30 +0000
Message-ID: <261394.c1766564160@nixpkgs.nixlore.dev>
In-Reply-To: <261394@nixpkgs.nixlore.dev>
References: <261394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261394#issuecomment-1766564160
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you clone this branch: https://github.com/blitz/nixos-appliance-example/tree/erofs-borken

You can do:

```console
$ nix -L build .\#nixosConfigurations.image.config.system.build.image 
$ mkdir /tmp/erofs
$ sudo mount -t erofs result/image.linux-generic.raw /tmp/erofs
$ du -d1 /tmp/erofs > /dev/null
du: cannot access '/tmp/foo/dk5vk3c9zknbjzzxmiglzv46qgv32gb0-tzdata-2023c/share/zoneinfo/Brazil/Acre': Structure needs cleaning
du: cannot access '/tmp/foo/dk5vk3c9zknbjzzxmiglzv46qgv32gb0-tzdata-2023c/share/zoneinfo/Brazil/DeNoronha': Structure needs cleaning
du: cannot access '/tmp/foo/dk5vk3c9zknbjzzxmiglzv46qgv32gb0-tzdata-2023c/share/zoneinfo/Brazil/East': Structure needs cleaning
du: cannot access '/tmp/foo/dk5vk3c9zknbjzzxmiglzv46qgv32gb0-tzdata-2023c/share/zoneinfo/Brazil/West': Structure needs cleaning
du: cannot access '/tmp/foo/dk5vk3c9zknbjzzxmiglzv46qgv32gb0-tzdata-2023c/share/zoneinfo/Canada/Atlantic': Structure needs cleaning
...
```

This references some pretty experimental nixpkgs, so it might build a while. But none of the nixpkgs changes should be relevant to the broken erofs image.
