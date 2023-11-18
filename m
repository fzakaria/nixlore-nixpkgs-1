From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snmpwn: init at 0.97b
Date: Sat, 18 Nov 2023 23:53:11 +0000
Message-ID: <265630.rc1398290532@nixpkgs.nixlore.dev>
In-Reply-To: <265630.patch.0ef601653342@nixpkgs.nixlore.dev>
References: <265630@nixpkgs.nixlore.dev> <265630.patch.0ef601653342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265630#discussion_r1398290532
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snmpwn/package.nix b/pkgs/by-name/sn/snmpwn/package.nix

https://github.com/hatlord/snmpwn/blob/0dee1d02e1d24159664ad56533a081f0039a68bf/snmpwn.rb#L46C26-L46C34

```
$ nix-locate -w --top-level  -- "bin/snmpwalk"
net-snmp.bin                                     17,224 x /nix/store/i8nr6213s1w7qq1p0y191dxvq0g70wdd-net-snmp-5.9.4-bin/bin/snmpwalk
```

use `substituteInPlace` to replace `cmd.run!("snmpwalk` to `cmd.run!("${lib.getExe' net-snmp "snmpwalk"}, assuming cmd.run can use absolute paths`
