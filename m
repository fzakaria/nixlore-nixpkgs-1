From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_invidious:_error_message_advises_to_set_`services.invidious?= =?utf-8?q?.database.user`_which_doesn=E2=80=99t_exist?=
Date: Wed, 03 Jan 2024 15:14:39 +0000
Message-ID: <278480.c1875531033@nixpkgs.nixlore.dev>
In-Reply-To: <278480@nixpkgs.nixlore.dev>
References: <278480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278480#issuecomment-1875531033
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure!
```
$ sudo -u postgres env psql --user=postgres --dbname=invidious
psql (14.10)
Type "help" for help.

invidious=# \dt
            List of relations
 Schema |      Name       | Type  | Owner
--------+-----------------+-------+-------
 public | channel_videos  | table | kemal
 public | channels        | table | kemal
 public | nonces          | table | kemal
 public | playlist_videos | table | kemal
 public | playlists       | table | kemal
 public | session_ids     | table | kemal
 public | users           | table | kemal
 public | videos          | table | kemal
(8 rows)
```

I see the problem now. I’ve tried to run the `REASSIGN` command without selecting the `invidious` database first. After running it with `invidious` database selected, service starts successfully. Thanks!
