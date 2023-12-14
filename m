From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.matrix-appservice-irc: systemd hardening breaks ExecStartPre script
Date: Thu, 14 Dec 2023 10:20:57 +0000
Message-ID: <273929.c1855571913@nixpkgs.nixlore.dev>
In-Reply-To: <273929@nixpkgs.nixlore.dev>
References: <273929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273929#issuecomment-1855571913
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any audit log statements in `dmesg` that could indicate what specific syscall was used?

The dmesg logs associated with all the systemctl restart I tried:
```
[    9.205137] audit: type=1326 audit(1702456441.544:2): auid=4294967295 uid=997 gid=998 ses=4294967295 subj=kernel pid=943 comm="sed" exe="/nix/store/9c5qm297qnvwcf7j0gm01qrslbiqz8rs-gnused-4.9/bin/sed" sig=31 arch=c000003e syscall=93 compat=0 ip=0x7f72b68de11b code=0x80000000
[  124.293424] audit: type=1326 audit(1702456557.628:3): auid=4294967295 uid=997 gid=998 ses=4294967295 subj=kernel pid=1254 comm="sed" exe="/nix/store/9c5qm297qnvwcf7j0gm01qrslbiqz8rs-gnused-4.9/bin/sed" sig=31 arch=c000003e syscall=93 compat=0 ip=0x7f0a152bb11b code=0x80000000
[  278.438142] audit: type=1326 audit(1702456711.773:4): auid=4294967295 uid=997 gid=998 ses=4294967295 subj=kernel pid=1427 comm="sed" exe="/nix/store/9c5qm297qnvwcf7j0gm01qrslbiqz8rs-gnused-4.9/bin/sed" sig=31 arch=c000003e syscall=93 compat=0 ip=0x7f54536fb11b code=0x80000000
[  303.530099] audit: type=1326 audit(1702456736.865:5): auid=4294967295 uid=997 gid=998 ses=4294967295 subj=kernel pid=1513 comm="chgrp" exe="/nix/store/bblyj5b3ii8n6v4ra0nb37cmi3lf8rz9-coreutils-9.3/bin/coreutils" sig=31 arch=c000003e syscall=260 compat=0 ip=0x7f10b156b14e code=0x80000000
```

syscall=93 and syscall=260 seems blocked.

> Are you sure your channel actually has the backport?

Yes, I am using NixOS 23.11 channel (updated yesterday). `./nixos/modules/services/matrix/appservice-irc.nix` contains:
```
        SystemCallFilter = [
          "@system-service @pkey @chown"
          "~@privileged @resources"
        ];
```
