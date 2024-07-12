From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Fri, 12 Jul 2024 16:24:19 +0000
Message-ID: <294504.rc1676169931@nixpkgs.nixlore.dev>
In-Reply-To: <294504.patch.435f51c37faf@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev> <294504.patch.435f51c37faf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1676169931
X-GitHub-Login: Ma27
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

I wonder if it would be feasible to compile nuked references in here only, i.e. pg_config returns the correct stuff, but this view returns nuked references only.

But I'm not aware of any uses of this, so I don't know if this even makes sense.
I think with good documentation I'm fine and a more sophisticated solution can be added in further iterations if this is actually requested by people.
