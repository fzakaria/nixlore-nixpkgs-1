From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spatialite_tools: fix build
Date: Thu, 06 Feb 2025 08:59:28 +0000
Message-ID: <379785.c2639204652@nixpkgs.nixlore.dev>
In-Reply-To: <379785@nixpkgs.nixlore.dev>
References: <379785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379785#issuecomment-2639204652
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks !

Here is the logs for the darwin failure:
```
/nix/store/x7m765hh1m4yikg9spw18lxldddvdnd0-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=link clang  -g -O2   -o spatialite shell.o -L/nix/store/0k78gq64ps03x7m9kg4h7829mrb322p2-libspatialite-5.1.0/lib -lspatialite  -lreadosm -lexpat -lsqlite3
/nix/store/x7m765hh1m4yikg9spw18lxldddvdnd0-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=link clang  -g -O2   -o spatialite_tool spatialite_tool.o -L/nix/store/0k78gq64ps03x7m9kg4h7829mrb322p2-libspatialite-5.1.0/lib -lspatialite -lreadosm -lexpat -lsqlite3
/nix/store/x7m765hh1m4yikg9spw18lxldddvdnd0-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=link clang  -g -O2   -o spatialite_network spatialite_network.o -L/nix/store/0k78gq64ps03x7m9kg4h7829mrb322p2-libspatialite-5.1.0/lib -lspatialite -lreadosm -lexpat -lsqlite3
/nix/store/x7m765hh1m4yikg9spw18lxldddvdnd0-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=link clang  -g -O2   -o shp_doctor shp_doctor.o -L/nix/store/0k78gq64ps03x7m9kg4h7829mrb322p2-libspatialite-5.1.0/lib -lspatialite -lreadosm -lexpat -lsqlite3
libtool: link: clang -g -O2 -o spatialite shell.o  -L/nix/store/0k78gq64ps03x7m9kg4h7829mrb322p2-libspatialite-5.1.0/lib /nix/store/0k78gq64ps03x7m9kg4h7829mrb322p2-libspatialite-5.1.0/lib/libspatialite.dylib /nix/store/rsfb0pcn3a4hn4jxrar5im85j144ky7l-readosm-1.1.0a/lib/libreadosm.dylib /nix/store/g841kalxzrcgyy8lcii5yjwgzpzc0f7y-expat-2.6.4/lib/libexpat.dylib /nix/store/b69y2x9qchlnc74cn0f6q2yl5cbdgilq-sqlite-3.47.2/lib/libsqlite3.dylib
libtool: link: clang -g -O2 -o spatialite_tool spatialite_tool.o  -L/nix/store/0k78gq64ps03x7m9kg4h7829mrb322p2-libspatialite-5.1.0/lib /nix/store/0k78gq64ps03x7m9kg4h7829mrb322p2-libspatialite-5.1.0/lib/libspatialite.dylib /nix/store/rsfb0pcn3a4hn4jxrar5im85j144ky7l-readosm-1.1.0a/lib/libreadosm.dylib /nix/store/g841kalxzrcgyy8lcii5yjwgzpzc0f7y-expat-2.6.4/lib/libexpat.dylib /nix/store/b69y2x9qchlnc74cn0f6q2yl5cbdgilq-sqlite-3.47.2/lib/libsqlite3.dylib
libtool: link: clang -g -O2 -o spatialite_network spatialite_network.o  -L/nix/store/0k78gq64ps03x7m9kg4h7829mrb322p2-libspatialite-5.1.0/lib /nix/store/0k78gq64ps03x7m9kg4h7829mrb322p2-libspatialite-5.1.0/lib/libspatialite.dylib /nix/store/rsfb0pcn3a4hn4jxrar5im85j144ky7l-readosm-1.1.0a/lib/libreadosm.dylib /nix/store/g841kalxzrcgyy8lcii5yjwgzpzc0f7y-expat-2.6.4/lib/libexpat.dylib /nix/store/b69y2x9qchlnc74cn0f6q2yl5cbdgilq-sqlite-3.47.2/lib/libsqlite3.dylib
/nix/store/x7m765hh1m4yikg9spw18lxldddvdnd0-bash-5.2p37/bin/bash ./libtool  --tag=CC   --mode=link clang  -g -O2   -o shp_sanitize shp_sanitize.o -L/nix/store/0k78gq64ps03x7m9kg4h7829mrb322p2-libspatialite-5.1.0/lib -lspatialite -lreadosm -lexpat -lsqlite3
Undefined symbols for architecture arm64:
  "_iconv", referenced from:
      _process_input in shell.o
      _convert_from_utf8 in shell.o
  "_iconv_close", referenced from:
      _do_meta_command in shell.o
      _process_input in shell.o
  "_iconv_open", referenced from:
      _do_meta_command in shell.o
      _process_input in shell.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:641: spatialite] Error 1
make[1]: *** Waiting for unfinished jobs....
libtool: link: clang -g -O2 -o shp_doctor shp_doctor.o  -L/nix/store/0k78gq64ps03x7m9kg4h7829mrb322p2-libspatialite-5.1.0/lib /nix/store/0k78gq64ps03x7m9kg4h7829mrb322p2-libspatialite-5.1.0/lib/libspatialite.dylib /nix/store/rsfb0pcn3a4hn4jxrar5im85j144ky7l-readosm-1.1.0a/lib/libreadosm.dylib /nix/store/g841kalxzrcgyy8lcii5yjwgzpzc0f7y-expat-2.6.4/lib/libexpat.dylib /nix/store/b69y2x9qchlnc74cn0f6q2yl5cbdgilq-sqlite-3.47.2/lib/libsqlite3.dylib
libtool: link: clang -g -O2 -o shp_sanitize shp_sanitize.o  -L/nix/store/0k78gq64ps03x7m9kg4h7829mrb322p2-libspatialite-5.1.0/lib /nix/store/0k78gq64ps03x7m9kg4h7829mrb322p2-libspatialite-5.1.0/lib/libspatialite.dylib /nix/store/rsfb0pcn3a4hn4jxrar5im85j144ky7l-readosm-1.1.0a/lib/libreadosm.dylib /nix/store/g841kalxzrcgyy8lcii5yjwgzpzc0f7y-expat-2.6.4/lib/libexpat.dylib /nix/store/b69y2x9qchlnc74cn0f6q2yl5cbdgilq-sqlite-3.47.2/lib/libsqlite3.dylib
make[1]: Leaving directory '/private/tmp/nix-build-spatialite-tools-5.1.0a.drv-0/spatialite-tools-5.1.0a'
make: *** [Makefile:525: all] Error 2
```
