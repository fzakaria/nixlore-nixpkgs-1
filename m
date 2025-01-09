From: "GameDungeon" <GameDungeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: calibre
Date: Thu, 09 Jan 2025 23:38:56 +0000
Message-ID: <357463.c2581454179@nixpkgs.nixlore.dev>
In-Reply-To: <357463@nixpkgs.nixlore.dev>
References: <357463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357463#issuecomment-2581454179
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Edit: I take this back, this was an issue with my setup**

Unfortunately, the build is still failing. I'm assuming with a different issue, but as this was never actually closed it does not make sense to open an new one.

Error

error: builder for '/nix/store/xv7fdl1qmq644fbmwbpbdhbn280qxfgk-calibre-7.22.0.drv' failed with exit code 1;
       last 25 log lines:
       >   File "/build/calibre-7.22.0/src/calibre/db/backend.py", line 399, in get_dict
       >     desc = ans.getdescription()
       >            ^^^^^^^^^^^^^^^^^^^^
       > apsw.ExecutionCompleteError: Can't get description for statements that have completed execution
       >
       > ======================================================================
       > ERROR: test_export_import (calibre.db.tests.filesystem.FilesystemTest.test_export_import)
       > ----------------------------------------------------------------------
       > Traceback (most recent call last):
       >   File "/build/calibre-7.22.0/src/calibre/db/tests/filesystem.py", line 301, in test_export_import
       >     raise ValueError('FTS indexing did not complete')
       > ValueError: FTS indexing did not complete
       >
       > ======================================================================
       > FAIL: test_fts_search (calibre.db.tests.fts_api.FTSAPITest.test_fts_search)
       > ----------------------------------------------------------------------
       > Traceback (most recent call last):
       >   File "/build/calibre-7.22.0/src/calibre/db/tests/fts_api.py", line 142, in test_fts_search
       >     self.assertFalse(fts.all_currently_dirty())
       > AssertionError: [(2, 'MD')] is not false
       >
       > ----------------------------------------------------------------------
       > Ran 338 tests in 126.459s
       >
       > FAILED (failures=1, errors=2, skipped=10)
       For full logs, run 'nix log /nix/store/xv7fdl1qmq644fbmwbpbdhbn280qxfgk-calibre-7.22.0.drv'.

Build Log

Running phase: qmakePrePhase
@nix { "action": "setPhase", "phase": "qmakePrePhase" }
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/45mgzchd21xffadpmxicb2cdn9mgjck5-calibre-7.22.0.tar.xz
source root is calibre-7.22.0
setting SOURCE_DATE_EPOCH to timestamp 1732852428 of file calibre-7.22.0/update-on-ox
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/f8s3hfx2g9vp1b00gvix1ra4wxsldr98-0001-only-plugin-update.patch
patching file src/calibre/gui2/update.py
applying patch /nix/store/14g5mw2gbd9df4qxdrpjy26pn4hh5prm-0007-Hardening-Qt-code.patch
patching file setup/build.py
Hunk #2 succeeded at 736 (offset 1 line).
applying patch /nix/store/myrf47p5l5hmwphi1x61g3555bj8806v-dont_build_unrar_plugin.patch
patching file src/calibre/ebooks/metadata/archive.py
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }

*
* Running build
*

Building 29 extensions
Compiling 39 files...
g++ -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/include/python3.12 '-DCALIBRE_MODINIT>

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/include/python3.12 '-DCALIBRE_MODINIT>

gcc -Wall -DNDEBUG -fno-strict-aliasing -pipe -O3 -fPIC -fvisibility=hidden -pthread -fdiagnostics-color=always -I/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/include/python3.12 '-DCALIBRE_MODINIT>
/build/calibre-7.22.0/src/calibre/utils/ffmpeg.c: In function ‘open_output_file’:
/build/calibre-7.22.0/src/calibre/utils/ffmpeg.c:242:5: warning: ‘sample_fmts’ is deprecated [-Wdeprecated-declarations]
  242 |     t->enc_ctx->sample_fmt = output_codec->sample_fmts[0];
      |     ^
In file included from /nix/store/qdz8aidi7rksr4g5cpxgz9iivrlsa247-ffmpeg-7.1-dev/include/libavcodec/avcodec.h:41,
                 from /build/calibre-7.22.0/src/calibre/utils/ffmpeg.c:17:
/nix/store/qdz8aidi7rksr4g5cpxgz9iivrlsa247-ffmpeg-7.1-dev/include/libavcodec/codec.h:219:32: note: declared here
error: writing to file: Broken pipe
