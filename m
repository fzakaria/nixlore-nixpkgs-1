From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mysql: remove fixed timeout and use notify service type
Date: Thu, 15 Feb 2024 08:28:03 +0000
Message-ID: <288166.c1945585246@nixpkgs.nixlore.dev>
In-Reply-To: <288166@nixpkgs.nixlore.dev>
References: <288166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288166#issuecomment-1945585246
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse My synthetic testing method was to add a `sleep 30` to the beginning of the `ExecStart` script to test that the `ExecStartPost` script is also postponed an additional 30 seconds. Technically, this doesn't test that MySQL itself waits to send the systemd `READY=1` status until after the socket is available - just going by upstream docs and observed behavior.

Here's the log of the `mysql` test with the 30 second delay but without sub-second resolution it's hard to confirm:
```
Feb 15 08:19:23 mariadb80 mysql-pre-start[861]: 2024-02-15T08:19:23.122910Z 0 [System] [MY-013169] [Server] /nix/store/vwcld5bqs1dg7h2ffcgz8am4vdrxw176-mysql-8.0.36/bin/mysqld (mysqld 8.0.36) initializing of server in progress as process 861
Feb 15 08:19:23 mariadb80 mysql-pre-start[861]: 2024-02-15T08:19:23.155992Z 1 [System] [MY-013576] [InnoDB] InnoDB initialization has started.
Feb 15 08:19:23 mariadb80 mysql-pre-start[861]: 2024-02-15T08:19:23.756727Z 1 [System] [MY-013577] [InnoDB] InnoDB initialization has ended.
Feb 15 08:19:24 mariadb80 mysql-pre-start[861]: 2024-02-15T08:19:24.149674Z 0 [Warning] [MY-013501] [Server] Ignoring --plugin-load[_add] list as the server is running with --initialize(-insecure).
Feb 15 08:19:25 mariadb80 mysql-pre-start[861]: 2024-02-15T08:19:25.123350Z 6 [Warning] [MY-010453] [Server] root@localhost is created with an empty password ! Please consider switching off the --initialize-insecure option.
Feb 15 08:19:27 mariadb80 mysql-start[988]: MySQL delay start...
Feb 15 08:19:57 mariadb80 mysql-start[988]: MySQL delay end...
Feb 15 08:19:57 mariadb80 mysql-start[988]: 2024-02-15T08:19:57.716130Z 0 [System] [MY-010116] [Server] /nix/store/vwcld5bqs1dg7h2ffcgz8am4vdrxw176-mysql-8.0.36/bin/mysqld (mysqld 8.0.36) starting as process 988
Feb 15 08:19:57 mariadb80 mysql-start[988]: 2024-02-15T08:19:57.732427Z 1 [System] [MY-013576] [InnoDB] InnoDB initialization has started.
Feb 15 08:19:58 mariadb80 mysql-start[988]: 2024-02-15T08:19:58.121585Z 1 [System] [MY-013577] [InnoDB] InnoDB initialization has ended.
Feb 15 08:19:58 mariadb80 mysql-start[988]: 2024-02-15T08:19:58.453086Z 0 [Warning] [MY-010068] [Server] CA certificate ca.pem is self signed.
Feb 15 08:19:58 mariadb80 mysql-start[988]: 2024-02-15T08:19:58.454453Z 0 [System] [MY-013602] [Server] Channel mysql_main configured to support TLS. Encrypted connections are now supported for this channel.
Feb 15 08:19:58 mariadb80 mysql-start[988]: 2024-02-15T08:19:58.478320Z 0 [System] [MY-011323] [Server] X Plugin ready for connections. Bind-address: '::' port: 33060, socket: /run/mysqld/mysqlx.sock
Feb 15 08:19:58 mariadb80 mysql-start[988]: 2024-02-15T08:19:58.479943Z 0 [System] [MY-010931] [Server] /nix/store/vwcld5bqs1dg7h2ffcgz8am4vdrxw176-mysql-8.0.36/bin/mysqld: ready for connections. Version: '8.0.36'  socket: '/run/mysqld/mysqld.sock'  port: 3306  Source distribution.
Feb 15 08:19:58 mariadb80 mysql-post-start[1162]: Creating initial database: testdb3
```
