From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `alsa-ucm-conf` refers to `/bin/rm` and `/bin/mkdir`
Date: Fri, 08 Mar 2024 14:35:06 +0000
Message-ID: <294170.c1985803367@nixpkgs.nixlore.dev>
In-Reply-To: <294170@nixpkgs.nixlore.dev>
References: <294170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294170#issuecomment-1985803367
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum, I don't think I made anything crazy. The errors and proof that the fix works:
```

[root@bestos:/home/leo]# cat /etc/nixos/flake.lock | rg nixpkgs_2 -C 6
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "nixpkgs_2": {
      "locked": {
        "lastModified": 1709569716,
        "narHash": "sha256-iOR44RU4jQ+YPGrn+uQeYAp7Xo7Z/+gT+wXJoGxxLTY=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "617579a787259b9a6419492eaac670a5f7663917",
--
    },
    "root": {
      "inputs": {
        "nix-index-database": "nix-index-database",
        "nix-software-center": "nix-software-center",
        "nixos-hardware": "nixos-hardware",
        "nixpkgs": "nixpkgs_2",
        "nixpkgsmusescorethree": "nixpkgsmusescorethree"
      }
    },
    "systems": {
      "locked": {
        "lastModified": 1681028828,

[root@bestos:/home/leo]# alsactl init
alsa-lib main.c:846:(execute_sequence) exec '/bin/rm -rf /var/lib/alsa/card0.conf.d' failed (exit code 1)

[root@bestos:/home/leo]# ln -s /var/run/current-system/sw/bin/rm /bin

[root@bestos:/home/leo]# alsactl init
alsa-lib main.c:846:(execute_sequence) exec '/bin/mkdir -p -m 0755 /var/lib/alsa/card0.conf.d' failed (exit code 1)

[root@bestos:/home/leo]# ln -s /var/run/current-system/sw/bin/mkdir /bin

[root@bestos:/home/leo]# alsactl init

```
