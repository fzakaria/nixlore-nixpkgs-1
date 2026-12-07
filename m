From: "mtahernia" <mtahernia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sd-image: use lsblk -npo PARTN to identify partition for sd-card expansion
Date: Mon, 07 Dec 2026 11:11:52 +0000
Message-ID: <390183.c7480171179@nixpkgs.nixlore.dev>
In-Reply-To: <390183@nixpkgs.nixlore.dev>
References: <390183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390183#issuecomment-7480171179
X-GitHub-Login: mtahernia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does this happen!

I just ran into this issue on latest stable (nixos-26.11-small).

`lsblk` adds padding, and a space causes problem in `sfdisk`.
 
```
Nov 05 21:25:29 time expand-root-partition-start[365]: sfdisk: failed to parse partition number: '2  '
```

https://github.com/NixOS/nixpkgs/blob/010f6833cf41ce578a94c594c9f805f6888386f8/nixos/modules/installer/sd-card/sd-image.nix#L403

Using raw flag (`-r`) for `lsblk` fixes this:
```diff
- partNum=$(${lib.getExe' pkgs.util-linux "lsblk"} -npo MAJ:MIN "$rootPart" | ${lib.getExe pkgs.gawk} -F: '{print $2}')
+ partNum=$(${lib.getExe' pkgs.util-linux "lsblk"} -nrpo MAJ:MIN "$rootPart" | ${lib.getExe pkgs.gawk} -F: '{print $2}')
```

This line has been totally changed in current master as it created other issues (#554294).
Seems that there is no need for opening a new issue for this.
