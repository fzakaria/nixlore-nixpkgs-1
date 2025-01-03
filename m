From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Immich upgrades might fail because of pgvectors indices
Date: Fri, 03 Jan 2025 17:04:13 +0000
Message-ID: <367967.c2569548463@nixpkgs.nixlore.dev>
In-Reply-To: <367967@nixpkgs.nixlore.dev>
References: <367967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367967#issuecomment-2569548463
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well in any case `pgvectors_upgrade()` didn't seem to suffice, I solved it via https://discourse.nixos.org/t/cant-run-immich-because-psql-broke-itself/53914/3

> Turns out I needed to restart the psql service, then run the below, then restart it again
> 
> ```
> $ sudo -u postgres psql -d immich                                 
> psql (16.4)
> Type "help" for help.
> 
> immich=# SELECT
>         I.relname AS indexname
>     FROM pg_index X JOIN
>          pg_class I ON I.oid = X.indexrelid JOIN
>          pg_am A ON A.oid = I.relam
>     WHERE A.amname = 'vectors';
>  indexname  
> ------------
>  clip_index
>  face_index
> (2 rows)
> 
> immich=# REINDEX INDEX clip_index;
> REINDEX
> immich=# REINDEX INDEX face_index;
> REINDEX
> ```
