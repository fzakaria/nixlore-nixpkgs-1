From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: heimdal
Date: Fri, 11 Oct 2024 13:09:22 +0000
Message-ID: <347616.c2407383275@nixpkgs.nixlore.dev>
In-Reply-To: <347616@nixpkgs.nixlore.dev>
References: <347616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347616#issuecomment-2407383275
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference in configure script output:

The new failing version:

```
checking /nix/store/7dxg936k24n5g2iiiw00gnmxb35dvpyr-db-5.3.28-dev/include/db.h usability... yes
checking /nix/store/7dxg936k24n5g2iiiw00gnmxb35dvpyr-db-5.3.28-dev/include/db.h presence... yes
checking for /nix/store/7dxg936k24n5g2iiiw00gnmxb35dvpyr-db-5.3.28-dev/include/db.h... yes
checking for db_create... yes, in -ldb-5
checking for dbopen... yes
checking for dbm_firstkey... yes
checking lmdb.h usability... no
checking lmdb.h presence... no
checking for lmdb.h... no
```

The good, previous version:

```
checking /nix/store/7dxg936k24n5g2iiiw00gnmxb35dvpyr-db-5.3.28-dev/include/db.h usability... yes
checking /nix/store/7dxg936k24n5g2iiiw00gnmxb35dvpyr-db-5.3.28-dev/include/db.h presence... yes
checking for /nix/store/7dxg936k24n5g2iiiw00gnmxb35dvpyr-db-5.3.28-dev/include/db.h... yes
checking for db_create... yes, in -ldb-5
checking for dbopen... no
checking for dbm_firstkey... no
checking lmdb.h usability... no
checking lmdb.h presence... no
checking for lmdb.h... no
checking dbm.h usability... no
checking dbm.h presence... no
checking for dbm.h... no
checking ndbm.h usability... yes
checking ndbm.h presence... yes
checking for ndbm.h... yes
checking for dbm_firstkey... yes
checking if ndbm is implemented with db... yes
```
