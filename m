From: "ostrolucky" <ostrolucky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazarr: Add missing dependency for PostgreSQL DB
Date: Sun, 22 Sep 2024 12:50:24 +0000
Message-ID: <340369.c2366772511@nixpkgs.nixlore.dev>
In-Reply-To: <340369@nixpkgs.nixlore.dev>
References: <340369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340369#issuecomment-2366772511
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well best way would be to have bazarr and postgresql running locally and try if it works together (according link I've posted). That's how I tested this change. Before adding this dep, I was getting this error
```
sep 07 00:43:22 Haswell bazarr[2786774]: ModuleNotFoundError: No module named 'psycopg2'
sep 07 00:43:22 Haswell bazarr[2786774]:     import psycopg2
sep 07 00:43:22 Haswell bazarr[2786774]:   File "/nix/store/fk9kyaabcsfs1yh5l2954qin601y98ry-bazarr-1.4.3/share/bazarr/bazarr/../libs/sqlalchemy/dialects/postgresql/psycopg2.py", line 690, in import_dbapi
sep 07 00:43:22 Haswell bazarr[2786774]:             ^^^^^^^^^^^^^^^^^^^^^^^^
sep 07 00:43:22 Haswell bazarr[2786774]:     dbapi = dbapi_meth(**dbapi_args)
sep 07 00:43:22 Haswell bazarr[2786774]:   File "/nix/store/fk9kyaabcsfs1yh5l2954qin601y98ry-bazarr-1.4.3/share/bazarr/bazarr/../libs/sqlalchemy/engine/create.py", line 599, in create_engine
sep 07 00:43:22 Haswell bazarr[2786774]:            ^^^^^^^^^^^^^^^^^^^
sep 07 00:43:22 Haswell bazarr[2786774]:     return fn(*args, **kwargs)  # type: ignore[no-any-return]
sep 07 00:43:22 Haswell bazarr[2786774]:   File "/nix/store/fk9kyaabcsfs1yh5l2954qin601y98ry-bazarr-1.4.3/share/bazarr/bazarr/../libs/sqlalchemy/util/deprecations.py", line 281, in warned
sep 07 00:43:22 Haswell bazarr[2786774]:   File "<string>", line 2, in create_engine
sep 07 00:43:22 Haswell bazarr[2786774]:              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
sep 07 00:43:22 Haswell bazarr[2786774]:     engine = create_engine(url, poolclass=NullPool, isolation_level="AUTOCOMMIT")
sep 07 00:43:22 Haswell bazarr[2786774]:   File "/nix/store/fk9kyaabcsfs1yh5l2954qin601y98ry-bazarr-1.4.3/share/bazarr/bazarr/app/database.py", line 57, in <module>
sep 07 00:43:22 Haswell bazarr[2786774]:     from app.database import init_db
sep 07 00:43:22 Haswell bazarr[2786774]:   File "/nix/store/fk9kyaabcsfs1yh5l2954qin601y98ry-bazarr-1.4.3/share/bazarr/bazarr/init.py", line 20, in <module>
sep 07 00:43:22 Haswell bazarr[2786774]:     ^^^^^^^^^^^^^^^^^^
sep 07 00:43:22 Haswell bazarr[2786774]:     from init import *  # noqa E402
sep 07 00:43:22 Haswell bazarr[2786774]:   File "/nix/store/fk9kyaabcsfs1yh5l2954qin601y98ry-bazarr-1.4.3/share/bazarr/bazarr/main.py", line 22, in <module>
sep 07 00:43:22 Haswell bazarr[2786774]: Traceback (most recent call last):
```
afterwards, I was getting past that (different error, but the one indicating postgresql module loads at least)
```
sep 07 00:48:17 Haswell bazarr[2790316]: sqlalchemy.exc.OperationalError: (psycopg2.OperationalError) connection to server at "localhost" (::1), port 5432 failed: FATAL:  no pg_hba.conf entry for host "::1>
sep 07 00:48:17 Haswell bazarr[2790316]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
sep 07 00:48:17 Haswell bazarr[2790316]:     conn = _connect(dsn, connection_factory=connection_factory, **kwasync)
sep 07 00:48:17 Haswell bazarr[2790316]:   File "/nix/store/820d69np275qs2bl43nri4z8kr8mfvnv-python3-3.12.5-env/lib/python3.12/site-packages/psycopg2/__init__.py", line 122, in connect
sep 07 00:48:17 Haswell bazarr[2790316]:            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
sep 07 00:48:17 Haswell bazarr[2790316]:     return self.loaded_dbapi.connect(*cargs, **cparams)
sep 07 00:48:17 Haswell bazarr[2790316]:   File "/nix/store/r2bqvn6kry1zvyv4j314qnf1pp8wdpaf-bazarr-1.4.3/share/bazarr/bazarr/../libs/sqlalchemy/engine/default.py", line 616, in connec
```
I'm not sure about easier way to test it :(
