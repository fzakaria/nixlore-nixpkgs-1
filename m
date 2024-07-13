From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 13 Jul 2024 08:41:01 +0000
Message-ID: <294504.rc1676787096@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1676169931@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1676169931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1676787096
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/patches/empty-pg-config-view-15+.patch b/pkgs/servers/sql/postgresql/patches/empty-pg-config-view-15+.patch
> @@ -0,0 +1,54 @@
> [...]
> +---
> +--- a/src/backend/utils/misc/pg_config.c
> ++++ b/src/backend/utils/misc/pg_config.c
> +@@ -32,20 +32,5 @@ pg_config(PG_FUNCTION_ARGS)
> + 	/* initialize our tuplestore */
> + 	InitMaterializedSRF(fcinfo, 0);
> + 
> +-	configdata = get_configdata(my_exec_path, &configdata_len);

> I wonder if it would be feasible to compile nuked references in here only, i.e. pg_config returns the correct stuff, but this view returns nuked references only.

This would only be possible by nuking those referenes in the final `postgres` executable, as we did before, since the `get_configdata` is actually compiled into `libpgport{,_sh}.a`, which is then used in both `pg_config` and `postgres` binaries.

Removing those references from `postgres` would require us to either list all those dependencies explicitly, or nuke **all** refs, even those which might be unproblematic. Even listing all the dependencies explicitly would still possibly remove more of the references, which were not part of the `pg_config` view in the first place.

Also having a broken `pg_config` view is not very attractive either.

> I think with good documentation I'm fine and a more sophisticated solution can be added in further iterations if this is actually requested by people.

Yeah, agreed. I will have a look at writing something up in the next iteration.
