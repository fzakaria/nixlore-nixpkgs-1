From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages/vimPlugins: update on 2024-09-16
Date: Fri, 20 Sep 2024 06:11:09 +0000
Message-ID: <342196.c2362905457@nixpkgs.nixlore.dev>
In-Reply-To: <342196@nixpkgs.nixlore.dev>
References: <342196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342196#issuecomment-2362905457
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 342196` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

We still have some failures on darwin unfortunately.
Even trying to build those packages sequentially does not solve the issue.

Logs (`sqlite`)

<detail>
```
Fail    ||      sqlite.db :open/:close creates new persistence database.
            ./lua/sqlite/stmt.lua:35: sqlite.lua: sql statement parse, , stmt: `insert into todo(title, desc, created) values(:title, :desc, :created) `, err: `(`table todo has no c>

            stack traceback:
                ./lua/sqlite/stmt.lua:35: in function 'parse'
                ./lua/sqlite/db.lua:278: in function 'eval'
                ...ua5.2-sqlite-v1.2.2-0.drv-0/source/test/auto/db_spec.lua:85: in function <...ua5.2-sqlite-v1.2.2-0.drv-0/source/test/auto/db_spec.lua:79>

Fail    ||      sqlite.db :open/:close connects to pre-existent database.
            ...ua5.2-sqlite-v1.2.2-0.drv-0/source/test/auto/db_spec.lua:99: attempt to index a nil value

            stack traceback:
                ...ua5.2-sqlite-v1.2.2-0.drv-0/source/test/auto/db_spec.lua:99: in function <...ua5.2-sqlite-v1.2.2-0.drv-0/source/test/auto/db_spec.lua:94>

Success ||      sqlite.db :open/:close returns data and time of creation
Success ||      sqlite.db :open/:close should accept pargma options
Fail    ||      sqlite.db :open/:close reopen db object.
            ./lua/sqlite/assert.lua:47: sqlite.lua: eval has failed to execute statement, ERRMSG: attempt to write a readonly database

            stack traceback:
                ./lua/sqlite/assert.lua:47: in function 'should_eval'
                ./lua/sqlite/db.lua:320: in function 'eval'
                ...ua5.2-sqlite-v1.2.2-0.drv-0/source/test/auto/db_spec.lua:126: in function <...ua5.2-sqlite-v1.2.2-0.drv-0/source/test/auto/db_spec.lua:122>

Fail    ||      sqlite.db :open_with works with initalized sql objects.
            ./lua/sqlite/assert.lua:47: sqlite.lua: eval has failed to execute statement, ERRMSG: attempt to write a readonly database

            stack traceback:
                ./lua/sqlite/assert.lua:47: in function 'should_eval'
                ./lua/sqlite/db.lua:320: in function 'eval'
                ...ua5.2-sqlite-v1.2.2-0.drv-0/source/test/auto/db_spec.lua:145: in function <...ua5.2-sqlite-v1.2.2-0.drv-0/source/test/auto/db_spec.lua:141>

Fail    ||      sqlite.db :open_with works without initalizing sql objects. (via uri)
            ./lua/sqlite/assert.lua:47: sqlite.lua: eval has failed to execute statement, ERRMSG: attempt to write a readonly database

            stack traceback:
                ./lua/sqlite/assert.lua:47: in function 'should_eval'
                ./lua/sqlite/db.lua:320: in function 'eval'
                ...ua5.2-sqlite-v1.2.2-0.drv-0/source/test/auto/db_spec.lua:162: in function 'func'
                ./lua/sqlite/db.lua:209: in function 'with_open'
                ...ua5.2-sqlite-v1.2.2-0.drv-0/source/test/auto/db_spec.lua:159: in function <...ua5.2-sqlite-v1.2.2-0.drv-0/source/test/auto/db_spec.lua:158>
```
