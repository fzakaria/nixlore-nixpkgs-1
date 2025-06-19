From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gale: 1.7.1 -> 1.8.2, add updateScript
Date: Thu, 19 Jun 2025 14:30:55 +0000
Message-ID: <418091.c2988308948@nixpkgs.nixlore.dev>
In-Reply-To: <418091@nixpkgs.nixlore.dev>
References: <418091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418091#issuecomment-2988308948
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure to delete old files for the project
```sh
nixpkgs on  gale via ❄  impure (shell) took 8m24s 
❯ ./result/bin/gale 
2025-06-19T14:24:28.922728Z  INFO gale: gale v1.8.2 running on linux
2025-06-19T14:24:28.945284Z  INFO gale::db: connecting to database at /home/redhawk/.local/share/com.kesomannen.gale/data.sqlite3 (exists: true)
2025-06-19T14:24:28.949979Z  INFO gale::db::migrate: migrating legacy save data
2025-06-19T14:24:28.957199Z ERROR gale: setup error: failed to migrate legacy save data

Caused by:
   0: failed to read game.json for repo
   1: No such file or directory (os error 2)

Location:
    src/util/fs.rs:98:18
^C

nixpkgs on  gale via ❄  impure (shell) took 16s 
❯ rm /home/redhawk/.local/share/com.kesomannen.gale/data.sqlite3

nixpkgs on  gale via ❄  impure (shell) 
❯ ./result/bin/gale 
2025-06-19T14:24:49.299959Z  INFO gale: gale v1.8.2 running on linux
2025-06-19T14:24:49.319150Z  INFO gale::db: connecting to database at /home/redhawk/.local/share/com.kesomannen.gale/data.sqlite3 (exists: false)
2025-06-19T14:24:49.338090Z  INFO gale::db::migrate: migrating legacy save data
2025-06-19T14:24:49.344390Z ERROR gale: setup error: failed to migrate legacy save data

Caused by:
   0: failed to read game.json for repo
   1: No such file or directory (os error 2)

Location:
    src/util/fs.rs:98:18
^C

```
