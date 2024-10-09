From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: heimdal
Date: Wed, 09 Oct 2024 23:11:59 +0000
Message-ID: <347616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347616
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build -A heimdal`

### Build log
```
Making all in hdb
make[2]: Entering directory '/private/tmp/nix-build-heimdal-7.8.0-unstable-2024-09-10.drv-2/source/lib/hdb'
../../lib/asn1/asn1_compile --option-file=./hdb.opt ./hdb.asn1 hdb_asn1
for genfile in 'asn1_Event.c asn1_GENERATION.c asn1_HDB_EncTypeList.c asn1_HDB_Ext_Aliases.c asn1_HDB_Ext_Constrained_delegation_acl.c asn1_HDB_Ext_KeyRotation.c asn1_HDB_Ext_KeySet.c asn1_HDB_Ext_Lan_Manager_
OWF.c asn1_HDB_Ext_Password.c asn1_HDB_Ext_PKINIT_acl.c asn1_HDB_Ext_PKINIT_cert.c asn1_HDB_Ext_PKINIT_hash.c asn1_HDB_EntryOrAlias.c asn1_HDB_entry_alias.c asn1_HDB_entry.c asn1_HDB_extension.c asn1_HDB_exten
sions.c asn1_HDB_keyset.c asn1_HDBFlags.c asn1_Key.c asn1_KeyRotation.c asn1_KeyRotationFlags.c asn1_Keys.c asn1_Salt.c'; do \
        clang-format -style='{BasedOnStyle: Mozilla, AlwaysBreakAfterReturnType: TopLevelDefinitions, IndentWidth: 4, SortIncludes: false}' -i ${genfile}; \
done
../../lib/com_err/compile_et hdb_err.et
cd .; perl ../../cf/make-proto.pl -q -P comment -o hdb-protos.h common.c db.c db3.c ext.c hdb-ldap.c hdb.c hdb-sqlite.c hdb-keytab.c hdb-mdb.c hdb-mitdb.c hdb_locl.h keys.c keytab.c dbinfo.c mkey.c ndbm.c prin
t.c || rm -f hdb-protos.h
updating hdb-protos.h
cd .; perl ../../cf/make-proto.pl -q -P comment -p hdb-private.h common.c db.c db3.c ext.c hdb-ldap.c hdb.c hdb-sqlite.c hdb-keytab.c hdb-mdb.c hdb-mitdb.c hdb_locl.h keys.c keytab.c dbinfo.c mkey.c ndbm.c pri
nt.c || rm -f hdb-private.h
updating hdb-private.h
make  all-am
make[3]: Entering directory '/private/tmp/nix-build-heimdal-7.8.0-unstable-2024-09-10.drv-2/source/lib/hdb'
  CC       test_dbinfo.o
  CC       common.lo
  CC       db.lo
db.c:54:5: error: use of undeclared identifier 'DB'
    DB *d = (DB*)db->hdb_db;
    ^
db.c:54:9: error: use of undeclared identifier 'd'
    DB *d = (DB*)db->hdb_db;
        ^
db.c:54:17: error: expected expression
    DB *d = (DB*)db->hdb_db;
                ^
db.c:54:14: error: use of undeclared identifier 'DB'
    DB *d = (DB*)db->hdb_db;
             ^
db.c:56:17: error: use of undeclared identifier 'd'
    heim_assert(d != 0, "Closing already closed HDB");
                ^
db.c:58:7: error: use of undeclared identifier 'd'
    (*d->close)(d);
      ^
db.c:58:17: error: use of undeclared identifier 'd'
    (*d->close)(d);
                ^
db.c:85:5: error: use of undeclared identifier 'DB'
    DB *d = (DB*)db->hdb_db;
    ^
db.c:85:9: error: use of undeclared identifier 'd'
    DB *d = (DB*)db->hdb_db;
        ^
db.c:85:17: error: expected expression
    DB *d = (DB*)db->hdb_db;
                ^
db.c:85:14: error: use of undeclared identifier 'DB'
    DB *d = (DB*)db->hdb_db;
             ^
db.c:90:17: error: use of undeclared identifier 'd'
        ret = (*d->sync)(d, 0);
                ^
db.c:90:26: error: use of undeclared identifier 'd'
        ret = (*d->sync)(d, 0);
                         ^
db.c:119:5: error: use of undeclared identifier 'DB'
    DB *d = (DB*)db->hdb_db;
    ^
db.c:119:9: error: use of undeclared identifier 'd'
    DB *d = (DB*)db->hdb_db;
        ^
db.c:119:17: error: expected expression
    DB *d = (DB*)db->hdb_db;
                ^
db.c:119:14: error: use of undeclared identifier 'DB'
    DB *d = (DB*)db->hdb_db;
             ^
db.c:120:5: error: use of undeclared identifier 'DBT'
    DBT key, value;
    ^
db.c:124:14: error: use of undeclared identifier 'd'
    code = (*d->seq)(d, &key, &value, flag);
             ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make[3]: *** [Makefile:1115: db.lo] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-heimdal-7.8.0-unstable-2024-09-10.drv-2/source/lib/hdb'
make[2]: *** [Makefile:932: all] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-heimdal-7.8.0-unstable-2024-09-10.drv-2/source/lib/hdb'
make[1]: *** [Makefile:590: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-heimdal-7.8.0-unstable-2024-09-10.drv-2/source/lib'
make: *** [Makefile:634: all-recursive] Error 1
```
### Additional context

This is happening on Darwin. The failure was triggered by https://github.com/NixOS/nixpkgs/pull/345129 that bumped the version.

### Notify maintainers

@jsierles @SuperSandro2000

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/ywvkxmphiy3d110p70qj174ici3zmhwg-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347616
