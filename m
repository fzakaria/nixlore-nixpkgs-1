From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Tue, 13 Aug 2024 15:02:44 +0000
Message-ID: <324127.r2235757143@nixpkgs.nixlore.dev>
In-Reply-To: <324127@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#pullrequestreview-2235757143
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a very hard time getting a dump of the docker-compose-based setup I currently have to work with a native deployment:

1. All used extensions must be set up manually beforehand. (See review comment.)
2. The owner must be set to the `immich` role instead of the `postgres` role used in docker-compose. (Can be hacked by passing the dump through `sed 's/OWNER TO postgres/OWNER TO immich/g'` but you could probably also write a fancy SQL statement to change it after the fact.)
3. Upload locations are relative but the immich executable runs in the root of its output path; causing it to never find any images you restore from backup.
4. The dump overrides the search path to `''` causing it to fail to find some things the statements in the dump itself define because they assume the `public` schema to be in the `search_path`.
5. The dump attempts to create the `public` schema which already exists.
6. The dump attempts to change the `public` schema's ownership which it's not allowed to because the schema is owned by the `postgres` role.

When you edit the dump to have the correct search path, not attempt to modify the `public` schema, apply the below patch and process owner names and original locations, it finally works.

    sed 's/OWNER TO postgres/OWNER TO immich/g' < /var/tmp/immich_dump_public.sql | sed 's|upload/library/|/var/lib/immich/upload/library/|g' | sudo -Hu immich psql -v ON_ERROR_STOP=1 immich

(Dump must be done on only the public schema like this:

    pg_dump -h localhost --user postgres immich -n public

)

We should look into why the immich executable has the output path set as its working directory; that's wrong. Interestingly, setting `WorkingDirectory = cfg.mediaLocation;` did not achieve the desired effect either.
