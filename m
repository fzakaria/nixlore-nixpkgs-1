From: "Izumemori" <Izumemori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrfs mount failure on nixos 25.05 & 25.05 live cd
Date: Mon, 19 May 2025 09:43:46 +0000
Message-ID: <408631.c2890362275@nixpkgs.nixlore.dev>
In-Reply-To: <408631@nixpkgs.nixlore.dev>
References: <408631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408631#issuecomment-2890362275
X-GitHub-Login: Izumemori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce with the following configuration
```nix
{ ... }:
let
  btrfsSubvol = subvol: {
    device = "/dev/disk/by-uuid/...";
    fsType = "btrfs";
    options = [
      "compress=zstd"
      "subvol=${subvol}"
    ];
  };
in
{
  fileSystems = {
    "/" = btrfsSubvol "root";
    "/home" = btrfsSubvol "home";
    "/nix" = btrfsSubvol "nix";

    // ...
  };
}

```

`btrfs-progs` version: `v6.14`
