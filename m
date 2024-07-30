From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Tue, 30 Jul 2024 19:29:39 +0000
Message-ID: <294504.rc1697472473@nixpkgs.nixlore.dev>
In-Reply-To: <294504.rc1676169931@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.rc1676169931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1697472473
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

> > I think with good documentation I'm fine and a more sophisticated solution can be added in further iterations if this is actually requested by people.
> 
> Yeah, agreed. I will have a look at writing something up in the next iteration.

Added something in the release notes and the postgresql.md doc. @Ma27 let me know if you have ideas to expand on that.
