From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg_top: 4.1.1 -> 4.1.3
Date: Fri, 13 Jun 2025 17:39:08 +0000
Message-ID: <415163.r2925697362@nixpkgs.nixlore.dev>
In-Reply-To: <415163@nixpkgs.nixlore.dev>
References: <415163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415163#pullrequestreview-2925697362
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

man-page is broken:

```
CMake Warning at CMakeLists.txt:137 (message):
  Cannot build man page without rst2man.py or rst2man...
```

```
$ man ./result/share/man/man1/pg_top.1.gz 
/home/ma27/.local/state/nix/profile/bin/man: command exited with status 1: /nix/store/zp3db1aj7gs7p73wkm9v76x36z641nsi-man-db-2.13.0/libexec/man-db/zsoelim | /nix/store/zp3db1aj7gs7p73wkm9v76x36z641nsi-man-db-2.13.0/libexec/man-db/manconv -f UTF-8:ISO-8859-1 -t UTF-8//IGNORE | preconv -e UTF-8 | tbl | nroff -mandoc -rLL=212n -rLT=212n -Tutf8
```

Also while at it, might be worthwhile to split outputs, i.e. man-pages into its own output.
