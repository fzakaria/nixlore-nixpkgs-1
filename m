From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-server: init module
Date: Thu, 07 Dec 2023 10:52:51 +0000
Message-ID: <272501.rc1418765996@nixpkgs.nixlore.dev>
In-Reply-To: <272501.rc1417926363@nixpkgs.nixlore.dev>
References: <272501@nixpkgs.nixlore.dev> <272501.rc1417926363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272501#discussion_r1418765996
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/rustdesk-server.nix b/nixos/modules/services/monitoring/rustdesk-server.nix
> @@ -0,0 +1,96 @@
> [...]
> +    };
> +  in lib.mkIf cfg.enable {
> +    users.users.rustdesk = {
> +      description = "System user for RustDesk";
> +      isSystemUser = true;
> +      group = "rustdesk";
> +    };
> +    users.groups.rustdesk = {};

Well, it looks like only the `hbbs` process needs to access the database, so maybe it's not an issue if the two processes don't have the same user…
```
[root@musi:/var/lib/rustdesk]# ls
db_v2.sqlite3  db_v2.sqlite3-shm  db_v2.sqlite3-wal  id_ed25519  id_ed25519.pub

[root@musi:/var/lib/rustdesk]# lsof .
COMMAND     PID     USER   FD   TYPE DEVICE SIZE/OFF    NODE NAME
hbbr    1099978 rustdesk  cwd    DIR    8,1     4096 5284441 .
hbbs    1099979 rustdesk  cwd    DIR    8,1     4096 5284441 .
bash    1167872     root  cwd    DIR    8,1     4096 5284441 .
lsof    1168024     root  cwd    DIR    8,1     4096 5284441 .
lsof    1168025     root  cwd    DIR    8,1     4096 5284441 .

[root@musi:/var/lib/rustdesk]# lsof db_v2.sqlite3*
COMMAND     PID     USER   FD   TYPE DEVICE SIZE/OFF    NODE NAME
hbbs    1099979 rustdesk  mem-r  REG    8,1    32768 5244174 db_v2.sqlite3-shm
hbbs    1099979 rustdesk    9ur  REG    8,1    24576 5244173 db_v2.sqlite3
hbbs    1099979 rustdesk   10u   REG    8,1        0 5244167 db_v2.sqlite3-wal
hbbs    1099979 rustdesk   11ur  REG    8,1    32768 5244174 db_v2.sqlite3-shm

[root@musi:/var/lib/rustdesk]# lsof id_ed25519*

[root@musi:/var/lib/rustdesk]#
```
