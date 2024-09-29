From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: refresh collation version before creating database
Date: Sun, 29 Sep 2024 22:10:38 +0000
Message-ID: <320323.c2381629068@nixpkgs.nixlore.dev>
In-Reply-To: <320323@nixpkgs.nixlore.dev>
References: <320323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320323#issuecomment-2381629068
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for raising the issue. So I've just hit this trying to upgrade nextcloud while adding immich. Now my postgresql service has 2 ExecPostStart: one for nextcloud, one for immich and in the first one bot service code is intertwined in the /nix/store/9gj1677xc7dqqs4621k02ncrbb96pizw-unit-script-postgresql-post-start/bin/postgresql-post-start script.
Because of the ExecPostStart failing, postgres is killed so I can't connect to it. 
I guess I can override the  settings of postgres in /etc/systemd/system/postgres.service.d/override.conf to remove the faulty ExecPostStart while I fix the db ? or I could start it manually ? 
what i usually like to do is to copy/paste/run the ExecStart but this is not possible with postgres because of the various knobs.
I tried to run
```
teto@~/ > sudo -u postgres PGDATA=/var/lib/postgresql/15 /nix/store/js6lq7dsqhsjvjpd4z54ya3d6cw6isap-postgresql-and-plugins-15.8/bin/postgres
[309374] LOG:  starting PostgreSQL 15.8 on x86_64-pc-linux-gnu, compiled by gcc (GCC) 13.3.0, 64-bit
[309374] LOG:  listening on IPv6 address "::1", port 5432
[309374] LOG:  listening on IPv4 address "127.0.0.1", port 5432
[309374] FATAL:  could not create lock file "/run/postgresql/.s.PGSQL.5432.lock": No such file or directory
[309374] LOG:  database system is shut down
```
but I guess I miss the runtime directory as well ? 

to sum up I wonder:
1/ if we could make it easier to start the postgres server by just copy/pasting the ExecStart part ? an explicit command could be  `postgres -D $PG_DATA` to avoid different source of truths while being more self-explanatory but I guess it's out of the question if you are familiar with postgres (which I am to a limited extent).  Maybe it could be made a comment instead ? Maybe the nixos module could expose a derivation (in passthru) that records the full explicit command (to start the server or even to connect to i) ?

2/ as it stands, it seems like it kills all the services depending on postgresql. So I can't run immich when nextcloud is in trouble. Maybe it's better if one can fail and not the other by moving the ExecPostStart into their own unit that services can depend upon ? The ExecPostStart in postgres could become an ExecPreStart for nextcloud ? I am no systemd wizard so not sure what makes the most sense.
