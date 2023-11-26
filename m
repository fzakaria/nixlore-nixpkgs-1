From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_osm2pgsql:_1.9.2_=E2=86=92_1.10.0?=
Date: Sun, 26 Nov 2023 16:27:00 +0000
Message-ID: <270173.c1826828026@nixpkgs.nixlore.dev>
In-Reply-To: <270173@nixpkgs.nixlore.dev>
References: <270173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270173#issuecomment-1826828026
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Draft_ for now, because **build fails**:
```
$ nix build -f . osm2pgsql
error: builder for '/nix/store/1n94v9jp14mq1lm6kdds5qc3kgprfh83-osm2pgsql-1.10.0.drv' failed with exit code 2;
       last 10 log lines:
       > [ 94%] Building CXX object src/CMakeFiles/osm2pgsql_lib.dir/reprojection-generic-proj6.cpp.o
       > [ 96%] Linking CXX static library libosm2pgsql.a
       > [ 96%] Built target osm2pgsql_lib
       > [ 98%] Building CXX object CMakeFiles/osm2pgsql.dir/src/osm2pgsql.cpp.o
       > [100%] Linking CXX executable osm2pgsql
       > [100%] Built target osm2pgsql
       > buildPhase completed in 59 seconds
       > installing
       > install flags: -j12 SHELL=/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/bash install-gen install
       > make: *** No rule to make target 'install-gen'.  Stop.
       For full logs, run 'nix log /nix/store/1n94v9jp14mq1lm6kdds5qc3kgprfh83-osm2pgsql-1.10.0.drv'.
```
output of `nix log /nix/store/1n94v9jp14mq1lm6kdds5qc3kgprfh83-osm2pgsql-1.10.0.drv`
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/gdrxgwyl2n5bq0ka3ni95l1n8djc60k5-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/r2z6m6pk14f3zgpndzwyqbc915xzbch8-osm2pgsql-1.10.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/r2z6m6pk14f3zgpndzwyqbc915xzbch8-osm2pgsql-1.10.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/r2z6m6pk14f3zgpndzwyqbc915xzbch8-osm2pgsql-1.10.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/r2z6m6pk14f3zgpndzwyqbc915xzbch8-osm2pgsql-1.10.0/share/doc/osm2pgsql -DCMAKE_INSTALL_INFODIR=/nix/store/r2z6m6pk14f3zgpndzwyqbc915xzbch8-osm2pgsql-1.10.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/r2z6m6pk14f3zgpndzwyqbc915xzbch8-osm2pgsql-1.10.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/r2z6m6pk14f3zgpndzwyqbc915xzbch8-osm2pgsql-1.10.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/r2z6m6pk14f3zgpndzwyqbc915xzbch8-osm2pgsql-1.10.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/r2z6m6pk14f3zgpndzwyqbc915xzbch8-osm2pgsql-1.10.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/r2z6m6pk14f3zgpndzwyqbc915xzbch8-osm2pgsql-1.10.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/r2z6m6pk14f3zgpndzwyqbc915xzbch8-osm2pgsql-1.10.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/90h6k8ylkgn81k10190v5c9ldyjpzgl9-gcc-wrapper-12.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/90h6k8ylkgn81k10190v5c9ldyjpzgl9-gcc-wrapper-12.3.0/bin/ranlib -DCMAKE_AR=/nix/store/90h6k8ylkgn81k10190v5c9ldyjpzgl9-gcc-wrapper-12.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/r2z6m6pk14f3zgpndzwyqbc915xzbch8-osm2pgsql-1.10.0 -DEXTERNAL_LIBOSMIUM=ON -DEXTERNAL_PROTOZERO=ON -DEXTERNAL_FMT=ON 
-- The CXX compiler identification is GNU 12.3.0
-- The C compiler identification is GNU 12.3.0
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/90h6k8ylkgn81k10190v5c9ldyjpzgl9-gcc-wrapper-12.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/90h6k8ylkgn81k10190v5c9ldyjpzgl9-gcc-wrapper-12.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Building osm2pgsql 1.10.0
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
-- Found ZLIB: /nix/store/8xgb8phqmfn9h971q7dg369h647i1aa0-zlib-1.3/lib/libz.so (found version "1.3")  
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE  
-- Found Protozero: /nix/store/y6ps4ksk6h9886g788dl50hbd6zm826a-protozero-1.7.1/include (found suitable version "1.7.1", minimum required is "1.6.3") 
-- Found EXPAT: /nix/store/7bj4kp0yf0camdasb88z4k4gy0dgm0ak-expat-2.5.0/lib/libexpat.so (found version "2.5.0") 
-- Found BZip2: /nix/store/155qsyx1mv11fsi48nz4dlc0vh1a3drx-bzip2-1.0.8/lib/libbz2.so (found version "1.0.8") 
-- Looking for BZ2_bzCompressInit
-- Looking for BZ2_bzCompressInit - found
-- Found Osmium: /nix/store/6mnckz0nzwjsw184q339h27wwi709hl3-libosmium-2.20.0/include (found suitable version "2.20.0", minimum required is "2.17.3") 
-- Building with Lua support
-- Found Lua: /nix/store/cl2brg1sv5x62vsrkrqwnqdbjrahizpi-lua-5.2.4/lib/liblua.so;/nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libm.so (found version "5.2.4") 
-- Found Boost: /nix/store/x1pywcr1cql9r271sl4m6h882hv2mczc-boost-1.81.0-dev/lib/cmake/Boost-1.81.0/BoostConfig.cmake (found suitable version "1.81.0", minimum required is "1.50") found components: system filesystem 
-- Found PostgreSQL: /nix/store/yn7s6ajc6y7yg36w1ym0lqdmnpk1lmbz-postgresql-15.5-lib/lib/libpq.so (found version "15.5")  
-- Found Proj [API 6] /nix/store/ywf8kmqh3mmgr3iwnqjhrdl6diq5kq35-proj-9.3.0/lib/libproj.so
-- Libraries used to build: Boost::system;Boost::filesystem;/nix/store/yn7s6ajc6y7yg36w1ym0lqdmnpk1lmbz-postgresql-15.5-lib/lib/libpq.so;/nix/store/8xgb8phqmfn9h971q7dg369h647i1aa0-zlib-1.3/lib/libz.so;/nix/store/7bj4kp0yf0camdasb88z4k4gy0dgm0ak-expat-2.5.0/lib/libexpat.so;/nix/store/155qsyx1mv11fsi48nz4dlc0vh1a3drx-bzip2-1.0.8/lib/libbz2.so;/nix/store/ywf8kmqh3mmgr3iwnqjhrdl6diq5kq35-proj-9.3.0/lib/libproj.so;/nix/store/cl2brg1sv5x62vsrkrqwnqdbjrahizpi-lua-5.2.4/lib/liblua.so;/nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libm.so
-- Did not find opencv and/or potrace library. Not building osm2pgsql-gen.
-- Looking for clang-tidy
-- Looking for clang-tidy - not found
--   Build target 'clang-tidy' will not be available.
-- Tests disabled. Set BUILD_TESTS=ON to enable tests.
-- Looking for pandoc
-- Looking for argparse-manpage
-- Looking for pandoc - not found
--   osm2pgsql manual page can not be built
-- Looking for argparse-manpage - not found
--   osm2pgsql-replication page can not be built
-- Configuring done (0.8s)
-- Generating done (0.0s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

[0m
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j12 SHELL=/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/bash
[  3%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/command-line-parser.cpp.o[0m
[  3%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/db-copy.cpp.o[0m
[  6%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/dependency-manager.cpp.o[0m
[  6%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/debug-output.cpp.o[0m
[  8%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/expire-tiles.cpp.o[0m
[ 10%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/expire-output.cpp.o[0m
[ 11%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/geom-functions.cpp.o[0m
[ 13%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/gazetteer-style.cpp.o[0m
[ 15%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/geom.cpp.o[0m
[ 18%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/geom-from-osm.cpp.o[0m
[ 18%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/geom-pole-of-inaccessibility.cpp.o[0m
[ 20%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/geom-box.cpp.o[0m
[ 22%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/logging.cpp.o[0m
[ 23%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/input.cpp.o[0m
[ 25%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/middle.cpp.o[0m
[ 27%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/middle-pgsql.cpp.o[0m
In file included from [01m[K/nix/store/6mnckz0nzwjsw184q339h27wwi709hl3-libosmium-2.20.0/include/osmium/builder/attr.hpp:37[m[K,
                 from [01m[K/build/source/src/osmtypes.hpp:27[m[K,
                 from [01m[K/build/source/src/geom-from-osm.cpp:11[m[K:
In member function '[01m[KTDerived& osmium::builder::OSMObjectBuilder<TDerived, T>::set_user(const char*) [with TDerived = osmium::builder::AreaBuilder; T = osmium::Area][m[K',
    inlined from '[01m[Kvoid osmium::builder::AreaBuilder::initialize_from_object(const osmium::OSMObject&)[m[K' at [01m[K/nix/store/6mnckz0nzwjsw184q339h27wwi709hl3-libosmium-2.20.0/include/osmium/builder/osm_object_builder.hpp:591:25[m[K,
    inlined from '[01m[Kbool osmium::area::GeomAssembler::operator()(const osmium::Way&, osmium::memory::Buffer&)[m[K' at [01m[K/nix/store/6mnckz0nzwjsw184q339h27wwi709hl3-libosmium-2.20.0/include/osmium/area/geom_assembler.hpp:88:51[m[K,
    inlined from '[01m[Kvoid geom::create_polygon(geometry_t*, const osmium::Way&)[m[K' at [01m[K/build/source/src/geom-from-osm.cpp:87:19[m[K:
[01m[K/nix/store/6mnckz0nzwjsw184q339h27wwi709hl3-libosmium-2.20.0/include/osmium/builder/osm_object_builder.hpp:473:45:[m[K [01;35m[Kwarning: [m[K'[01m[Ksize_t strlen(const char*)[m[K' reading 1 or more bytes from a region of size 0 [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wstringop-overread-Wstringop-overread]8;;[m[K]
  473 |                 const auto len = [01;35m[Kstd::strlen(user)[m[K;
      |                                  [01;35m[K~~~~~~~~~~~^~~~~~[m[K
In file included from [01m[K/nix/store/6mnckz0nzwjsw184q339h27wwi709hl3-libosmium-2.20.0/include/osmium/memory/buffer.hpp:38[m[K,
                 from [01m[K/build/source/src/geom-from-osm.hpp:16[m[K,
                 from [01m[K/build/source/src/geom-from-osm.cpp:10[m[K:
[01m[K/nix/store/6mnckz0nzwjsw184q339h27wwi709hl3-libosmium-2.20.0/include/osmium/osm/entity.hpp:[m[K In function '[01m[Kvoid geom::create_polygon(geometry_t*, const osmium::Way&)[m[K':
[01m[K/nix/store/6mnckz0nzwjsw184q339h27wwi709hl3-libosmium-2.20.0/include/osmium/osm/entity.hpp:64:11:[m[K [01;36m[Knote: [m[Kat offset [34, 42] into source object '[01m[Kosmium::OSMEntity::<anonymous>[m[K' of size 8
   64 |     class [01;36m[KOSMEntity[m[K : public osmium::memory::Item {
      |           [01;36m[K^~~~~~~~~[m[K
[ 28%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/middle-ram.cpp.o[0m
In member function '[01m[KTDerived& osmium::builder::OSMObjectBuilder<TDerived, T>::set_user(const char*) [with TDerived = osmium::builder::AreaBuilder; T = osmium::Area][m[K',
    inlined from '[01m[Kvoid osmium::builder::AreaBuilder::initialize_from_object(const osmium::OSMObject&)[m[K' at [01m[K/nix/store/6mnckz0nzwjsw184q339h27wwi709hl3-libosmium-2.20.0/include/osmium/builder/osm_object_builder.hpp:591:25[m[K,
    inlined from '[01m[Kbool osmium::area::GeomAssembler::operator()(const osmium::Relation&, const osmium::memory::Buffer&, osmium::memory::Buffer&)[m[K' at [01m[K/nix/store/6mnckz0nzwjsw184q339h27wwi709hl3-libosmium-2.20.0/include/osmium/area/geom_assembler.hpp:116:51[m[K,
    inlined from '[01m[Kvoid geom::create_multipolygon(geometry_t*, const osmium::Relation&, const osmium::memory::Buffer&)[m[K' at [01m[K/build/source/src/geom-from-osm.cpp:213:19[m[K:
[01m[K/nix/store/6mnckz0nzwjsw184q339h27wwi709hl3-libosmium-2.20.0/include/osmium/builder/osm_object_builder.hpp:473:45:[m[K [01;35m[Kwarning: [m[K'[01m[Ksize_t strlen(const char*)[m[K' reading 1 or more bytes from a region of size 0 [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wstringop-overread-Wstringop-overread]8;;[m[K]
  473 |                 const auto len = [01;35m[Kstd::strlen(user)[m[K;
      |                                  [01;35m[K~~~~~~~~~~~^~~~~~[m[K
In file included from [01m[K/nix/store/6mnckz0nzwjsw184q339h27wwi709hl3-libosmium-2.20.0/include/osmium/builder/osm_object_builder.hpp:46[m[K:
[01m[K/nix/store/6mnckz0nzwjsw184q339h27wwi709hl3-libosmium-2.20.0/include/osmium/osm/relation.hpp:[m[K In function '[01m[Kvoid geom::create_multipolygon(geometry_t*, const osmium::Relation&, const osmium::memory::Buffer&)[m[K':
[01m[K/nix/store/6mnckz0nzwjsw184q339h27wwi709hl3-libosmium-2.20.0/include/osmium/osm/relation.hpp:162:11:[m[K [01;36m[Knote: [m[Kat offset [34, 42] into source object '[01m[Kosmium::Relation::<anonymous>[m[K' of size 32
  162 |     class [01;36m[KRelation[m[K : public OSMObject {
      |           [01;36m[K^~~~~~~~[m[K
[ 30%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/node-locations.cpp.o[0m
[ 32%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/node-persistent-cache.cpp.o[0m
[ 33%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/ordered-index.cpp.o[0m
[ 35%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/osmdata.cpp.o[0m
[ 37%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/output-gazetteer.cpp.o[0m
[ 38%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/output-null.cpp.o[0m
[ 40%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/output-pgsql.cpp.o[0m
[ 42%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/output.cpp.o[0m
[ 44%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/pgsql.cpp.o[0m
[ 45%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/pgsql-capabilities.cpp.o[0m
[ 47%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/pgsql-helper.cpp.o[0m
[ 49%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/progress-display.cpp.o[0m
[ 50%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/properties.cpp.o[0m
[ 52%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/reprojection.cpp.o[0m
[ 54%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/table.cpp.o[0m
[ 55%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/taginfo.cpp.o[0m
[ 57%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/tagtransform-c.cpp.o[0m
[ 59%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/tagtransform.cpp.o[0m
[ 61%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/tile.cpp.o[0m
[ 62%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/thread-pool.cpp.o[0m
[ 64%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/util.cpp.o[0m
[ 66%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/wildcmp.cpp.o[0m
[ 67%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/wkb.cpp.o[0m
[ 69%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/flex-index.cpp.o[0m
[ 71%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/flex-table.cpp.o[0m
[ 72%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/flex-table-column.cpp.o[0m
[ 74%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/flex-lua-expire-output.cpp.o[0m
[ 76%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/flex-lua-geom.cpp.o[0m
[ 77%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/flex-lua-index.cpp.o[0m
[ 79%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/flex-lua-table.cpp.o[0m
[ 81%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/flex-write.cpp.o[0m
[ 83%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/geom-transform.cpp.o[0m
[ 84%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/lua-setup.cpp.o[0m
[ 86%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/lua-utils.cpp.o[0m
[ 88%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/output-flex.cpp.o[0m
[ 89%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/tagtransform-lua.cpp.o[0m
[ 91%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/lua-init.cpp.o[0m
[ 93%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/version.cpp.o[0m
[ 94%] [32mBuilding CXX object src/CMakeFiles/osm2pgsql_lib.dir/reprojection-generic-proj6.cpp.o[0m
[ 96%] [32m[1mLinking CXX static library libosm2pgsql.a[0m
[ 96%] Built target osm2pgsql_lib
[ 98%] [32mBuilding CXX object CMakeFiles/osm2pgsql.dir/src/osm2pgsql.cpp.o[0m
[100%] [32m[1mLinking CXX executable osm2pgsql[0m
[100%] Built target osm2pgsql
buildPhase completed in 59 seconds
@nix { "action": "setPhase", "phase": "installPhase" }
installing
install flags: -j12 SHELL=/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/bash install-gen install
make: *** No rule to make target 'install-gen'.  Stop.
```
@NixOS/geospatial, I could use some help here. I can get the build to pass by removing https://github.com/NixOS/nixpkgs/blob/e8e9e4854a96003f5625cec173415a4a4823eef3/pkgs/tools/misc/osm2pgsql/default.nix#L64, but I don't see why that make target shouldn't be available anymore, as I can't spot any corresponding changes to the CMake configs in https://github.com/osm2pgsql-dev/osm2pgsql/compare/1.9.2...1.10.0.
