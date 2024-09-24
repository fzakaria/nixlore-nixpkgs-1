From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Tue, 24 Sep 2024 19:46:49 +0000
Message-ID: <324127.c2372235471@nixpkgs.nixlore.dev>
In-Reply-To: <324127@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#issuecomment-2372235471
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to migrate my Docker Compose deployment. An issue I ran into was that file paths in the database were relative to immich's working directory, meaning that everything was prefixed with `upload/`. I was able to remedy this by replacing `upload/` with my `mediaLocation` (which is also what the `UPLOAD_LOCATION` variable from my Compose deployment pointed to).

> [!NOTE]
> This is what worked for **my installation** that is a few years old. I am not sure if newer installations behave differently. Some facts about my Docker Compose installation:
> - The database is called `immich`
> - The database user is called `immich`
> - My `UPLOAD_LOCATION` (docker mount path) is set to `/media/immich-library`

0. Make a backup of your current library and save a copy of the following database dump
1. Enable NixOS Immich and switch. This will start an empty instance of Immich but will create the database and database user for us.1 **In my case** it looked like this:
```nix
services.immich = {
  enable = true;
  mediaLocation = "/media/immich-library";
};
```
2. Stop NixOS Immich
	* `systemctl stop immich-server.service immich-machine-learning.service`
3. Stop Docker Immich. Leave your postgres container running
4. Dump your database. The following command is going to dump it into Postgres' data directory, so it will be easy to access from your host system.
	* `docker compose exec database pg_dump --user immich -f /var/lib/postgresql/data/dump.sql immich`
5. Fix unset search_path variable.2
	* `sed -i "s#SELECT pg_catalog.set_config('search_path', '', false);#SELECT pg_catalog.set_config('search_path', 'public', false);#" </path/to/immich/compose>/postgres/dump.sql`
6. Replace `upload/` path prefix.3 **In my case** I replace it with `/media/immich-library`.
	* `sed -i "s#upload/#/media/immich-library#g" </path/to/immich/compose>/postgres/dump.sql`
> [!WARNING]
> In cases where a file is somehow stuck in your `<library>/uploads/` folder, the previous `sed` command will create an invalid path (i.e. `upload/upload/...` -> `/media/immich-library//media/immich-library/...`). Make sure to catch these cases if present. In my case there was a single file that was referenced like this in the `assets` table and I was able to fix it manually after the fact.
7. Prepare NixOS database
```
sudo -u postgres psql immich
immich=# <paste following codeblock and exit>
```
```sql
DROP SCHEMA public CASCADE;
DROP SCHEMA vectors CASCADE;

CREATE SCHEMA public;

CREATE EXTENSION IF NOT EXISTS unaccent;
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS vectors;
CREATE EXTENSION IF NOT EXISTS cube;
CREATE EXTENSION IF NOT EXISTS earthdistance;
CREATE EXTENSION IF NOT EXISTS pg_trgm;

ALTER SCHEMA public OWNER TO immich;
ALTER SCHEMA vectors OWNER TO immich;
GRANT SELECT ON TABLE pg_vector_index_stat TO immich;

ALTER EXTENSION vectors UPDATE;
```
8. Import your dump. Make sure the file is readable. I moved it to a location that is readable by the postgres user.
	* `sudo -u postgres psql immich -f </path/to/immich/compose>/postgres/dump.sql`
9. Start NixOS Immich
	* `systemctl start immich-server.service immich-machine-learning.service`
10. Make sure you can actually view images on the web app.

If any of these steps fail, you should have your original (unmodified!) database as well as a backup of your media location.

1: As a precaution, you could make your existing Immich library read-only (i.e. chown -R `root:root` /media/immich-library) to avoid any modifications done by this empty installation of Immich.
2: Restoring a dump that uses Postgres `earthdistance` seems to fail if search_path isn't set to the target schema. See [this StackOverflow comment](https://stackoverflow.com/questions/49702964/postgres-import-to-rds-could-not-execute-query-error-type-earth-does-not-ex#comment86441215_49702964)
3: Perhaps you can inspect your database dump for this first. In my case every file reference started with `upload/` (i.e. `upload/thumbs/` instead of just `thumbs/`)

---

I hope this helps someone out there trying to get this working.
