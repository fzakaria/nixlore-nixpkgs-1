From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: Crash on launch
Date: Mon, 10 Mar 2025 09:11:19 +0000
Message-ID: <388300.c2709889283@nixpkgs.nixlore.dev>
In-Reply-To: <388300@nixpkgs.nixlore.dev>
References: <388300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388300#issuecomment-2709889283
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it works with `--factory-startup`, then the problem is related to your Blender config.

`--factory-startup` does not visibly change the behavior.

> Can you try launching with `blender --debug --debug-all --factory-startup` and posting the output?

Now its output seems more helpful:

```sh_session
$ blender --debug --debug-all --factory-startup                                                                                                                                     Switching to fully guarded memory allocator.
Blender 4.2.3 LTS
argv[0] = /run/current-system/sw/bin/blender
argv[1] = --python-use-system-env
argv[2] = --debug
argv[3] = --debug-all
argv[4] = --factory-startup
graph_id_tag_update: id=SCScene flags=BASE_FLAGS source=USER_EDIT
graph_id_tag_update: id=GRScene Collection flags=GEOMETRY, ID_RECALC_HIERARCHY source=USER_EDIT
DEG_relations_tag_update: Tagging relations for update.
graph_id_tag_update: id=GRScene Collection flags=GEOMETRY, ID_RECALC_HIERARCHY source=USER_EDIT
graph_id_tag_update: id=GRCollection flags=GEOMETRY, ID_RECALC_HIERARCHY source=USER_EDIT
graph_id_tag_update: id=GROVERRIDE_RESYNC_LEFTOVERS flags=GEOMETRY, ID_RECALC_HIERARCHY source=USER_EDIT
graph_id_tag_update: id=GRScene Collection flags=COPY_ON_EVAL source=USER_EDIT
graph_id_tag_update: id=SCScene flags=COPY_ON_EVAL source=USER_EDIT
graph_id_tag_update: id=GRCollection flags=COPY_ON_EVAL source=USER_EDIT
graph_id_tag_update: id=GROVERRIDE_RESYNC_LEFTOVERS flags=COPY_ON_EVAL source=USER_EDIT
graph_id_tag_update: id=GRScene Collection flags=GEOMETRY, ID_RECALC_HIERARCHY source=USER_EDIT
graph_id_tag_update: id=GRCollection flags=GEOMETRY, ID_RECALC_HIERARCHY source=USER_EDIT
graph_id_tag_update: id=GROVERRIDE_RESYNC_LEFTOVERS flags=GEOMETRY, ID_RECALC_HIERARCHY source=USER_EDIT
graph_id_tag_update: id=GRScene Collection flags=COPY_ON_EVAL source=USER_EDIT
graph_id_tag_update: id=SCScene flags=COPY_ON_EVAL source=USER_EDIT
graph_id_tag_update: id=GRCollection flags=COPY_ON_EVAL source=USER_EDIT
graph_id_tag_update: id=GROVERRIDE_RESYNC_LEFTOVERS flags=COPY_ON_EVAL source=USER_EDIT
graph_id_tag_update: id=GRScene Collection flags=TRANSFORM, GEOMETRY, COPY_ON_EVAL source=USER_EDIT
graph_id_tag_update: id=SCScene flags=TRANSFORM, GEOMETRY, COPY_ON_EVAL source=USER_EDIT
graph_id_tag_update: id=SCScene flags=TRANSFORM, GEOMETRY, COPY_ON_EVAL source=USER_EDIT
DEG_relations_tag_update: Tagging relations for update.
DEG_relations_tag_update: Tagging relations for update.
graph_id_tag_update: id=GROVERRIDE_RESYNC_LEFTOVERS flags=TRANSFORM, GEOMETRY, COPY_ON_EVAL source=USER_EDIT
DEG_relations_tag_update: Tagging relations for update.
graph_id_tag_update: id=GRScene Collection flags=GEOMETRY, ID_RECALC_HIERARCHY source=USER_EDIT
graph_id_tag_update: id=GRCollection flags=GEOMETRY, ID_RECALC_HIERARCHY source=USER_EDIT
graph_id_tag_update: id=GRScene Collection flags=COPY_ON_EVAL source=USER_EDIT
graph_id_tag_update: id=SCScene flags=COPY_ON_EVAL source=USER_EDIT
graph_id_tag_update: id=GRCollection flags=COPY_ON_EVAL source=USER_EDIT
DEG_relations_tag_update: Tagging relations for update.
graph_id_tag_update: id=GRScene Collection flags=GEOMETRY, ID_RECALC_HIERARCHY source=USER_EDIT
graph_id_tag_update: id=GRCollection flags=GEOMETRY, ID_RECALC_HIERARCHY source=USER_EDIT
graph_id_tag_update: id=GRScene Collection flags=COPY_ON_EVAL source=USER_EDIT
graph_id_tag_update: id=SCScene flags=COPY_ON_EVAL source=USER_EDIT
graph_id_tag_update: id=GRCollection flags=COPY_ON_EVAL source=USER_EDIT
Received X11 Error:
        error code:   167
        request code: 152
        minor code:   0
        error text:   GLXBadFBConfig
Received X11 Error:
        error code:   167
        request code: 152
        minor code:   0
        error text:   GLXBadFBConfig
Received X11 Error:
        error code:   167
        request code: 152
        minor code:   0
        error text:   GLXBadFBConfig
Received X11 Error:
        error code:   167
        request code: 152
        minor code:   0
        error text:   GLXBadFBConfig
Writing: /tmp/blender.crash.txt
[1]    19387 segmentation fault (core dumped)  blender --debug --debug-all --factory-startup
```

`/tmp/blender.crash.txt`:
```
# Blender 4.2.3, Unknown revision

# backtrace
/run/current-system/sw/bin/blender() [0xdf3b63]
/run/current-system/sw/bin/blender() [0x68bc30]
/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libc.so.6(+0x40620) [0x6b2862eee620]
/run/current-system/sw/bin/blender() [0xe8953c]
/run/current-system/sw/bin/blender() [0xe8959d]
/run/current-system/sw/bin/blender() [0xe45494]
/run/current-system/sw/bin/blender() [0xe5fd15]
/run/current-system/sw/bin/blender() [0xe64a6f]
/run/current-system/sw/bin/blender() [0x63b660]
/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libc.so.6(+0x2a27e) [0x6b2862ed827e]
/nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libc.so.6(__libc_start_main+0x89) [0x6b2862ed8339]
/run/current-system/sw/bin/blender() [0x686fb5]

# Python backtrace
```

For comparison, FreeCAD, GIMP, Krita, and Inkscape all are able to open without crashing, although I don't know whether any of those try to use OpenGL to the same degree as Blender.
