From: "landure" <landure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kmscon: custom build fails on xlstproc call in step 82/87 on i686
Date: Sat, 19 Apr 2025 06:12:49 +0000
Message-ID: <399973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399973
X-GitHub-Login: landure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When building a custom kmscon using this overlay:

```nix
  nixpkgs.overlays = [ (final: prev: {
    unstable = import nixpkgs-unstable { system = prev.system; };
    kmscon = final.unstable.kmscon.overrideAttrs ({
        mesonFlags = [ "-Dbackspace_sends_delete=true" ];
    });
  })];
```

The build fails on this error:

[82/87] Generating docs/kmscon.1 with a custom command
I/O error : Attempt to load network entity: http://www.oasis-open.org/docbook/xml/4.2/docbookx.dtd
docs/kmscon.1.xml:3: warning: failed to load external entity "http://www.oasis-open.org/docbook/xml/4.2/docbookx.dtd"
          "http://www.oasis-open.org/docbook/xml/4.2/docbookx.dtd">

The failing command is (found in [kmscon's meson.build](https://github.com/Aetf/kmscon/blob/118558df168c92c2edd53325a5cbed4a4acb411a/docs/meson.build#L6)):

```bash
   xsltproc,
      '--stringparam', 'man.authors.section.enabled', '0',
      '--stringparam', 'man.copyright.section.enabled', '0',
      '--stringparam', 'funcsynopsis.style', 'ansi',
      '--stringparam', 'man.output.quietly', '1',
      '--nonet',
      '-o', '@OUTPUT@',
      manpages_stylesheet,
      '@INPUT@'
```

**proposed solution:** add `docbook-xsl-nons` to kmscon `nativeBuildInputs` (see [warning: failed to load external entity](https://stackoverflow.com/questions/6918938/warning-failed-to-load-external-entity)).

### Steps to reproduce

Try to build unstable kmscon with this overlay on a minimal nix system:

```nix
  nixpkgs.overlays = [ (final: prev: {
    unstable = import nixpkgs-unstable { system = prev.system; };
    kmscon = final.unstable.kmscon.overrideAttrs ({
        mesonFlags = [ "-Dbackspace_sends_delete=true" ];
    });
  })];
```


### Expected behaviour

the kmscon.1 man page build successfully

### Screenshots

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/p6sw9ibmlqblk2pk2i959q9p0bdylnys-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/5q42yih8190f8v4qhc3cxfhc3hkv3qdf-sandbox.patch
patching file meson.build
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/07krkyqas7h8ag10yk2f83yjxhkxz2rh-kmscon-9.0.0-unstable-2025-01-09 --libdir=/nix/store/07k>
The Meson build system
Version: 1.7.0
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: kmscon
Project version: 9.0.0
C compiler for the host machine: gcc (gcc 14.2.1 "gcc (GCC) 14.2.1 20241116")
C linker for the host machine: gcc ld.bfd 2.43.1
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/2ijmf0rg27gn78widiljfx9m7cfggjm0-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency systemd found: YES 257
Run-time dependency xkbcommon found: YES 1.7.0
Run-time dependency libtsm found: YES 4.0.2
Run-time dependency libudev found: YES 257
Run-time dependency dl found: YES
Run-time dependency threads found: YES
Program python3 found: YES
Run-time dependency libsystemd found: YES 257
Run-time dependency libdrm found: YES 2.4.124
Run-time dependency gbm found: YES 25.0.1
Run-time dependency egl found: YES 1.5
Run-time dependency glesv2 found: YES 3.2
Run-time dependency pangoft2 found: YES 1.56.1
Run-time dependency pixman-1 found: YES 0.44.2
Program xsltproc found: YES (/nix/store/kwhhkx6r03xb210d2qx9ix4hcl1bm277-libxslt-1.1.42-bin/bin/xsltproc)
Run-time dependency check found: YES 0.15.2
Configuring config.h using configuration
Configuring kmscon.1.xml using configuration
Configuring kmscon using configuration
Configuring kmscon.service using configuration
Configuring kmsconvt@.service using configuration
Build targets in project: 20

kmscon 9.0.0

  Miscellaneous
    multi_seat            : true
    extra_debug           : false
    tests                 : true
    docs                  : true
    backspace_sends_delete: true

  Video Backends
    video_fbdev           : true
    video_drm2d           : true
    video_drm3d           : true

  Renderers
    renderer_bbulk        : true
    renderer_gltex        : true
    renderer_pixman       : true

  Font Backends
    font_unifont          : true
    font_pango            : true

  Session Types
    session_dummy         : true
    session_terminal      : true

  Directories
    prefix                : /nix/store/07krkyqas7h8ag10yk2f83yjxhkxz2rh-kmscon-9.0.0-unstable-2025-01-09
    libexecdir            : libexec/kmscon
    bindir                : bin
    sysconfdir            : etc/kmscon
    moduledir             : lib/kmscon
    mandir                : share/man
    systemdsystemunitdir  : lib/systemd

  User defined options
    auto_features         : enabled
    backspace_sends_delete: true
    bindir                : /nix/store/07krkyqas7h8ag10yk2f83yjxhkxz2rh-kmscon-9.0.0-unstable-2025-01-09/bin
    buildtype             : plain
    includedir            : /nix/store/07krkyqas7h8ag10yk2f83yjxhkxz2rh-kmscon-9.0.0-unstable-2025-01-09/include
    infodir               : /nix/store/07krkyqas7h8ag10yk2f83yjxhkxz2rh-kmscon-9.0.0-unstable-2025-01-09/share/info
    libdir                : /nix/store/07krkyqas7h8ag10yk2f83yjxhkxz2rh-kmscon-9.0.0-unstable-2025-01-09/lib
    libexecdir            : /nix/store/07krkyqas7h8ag10yk2f83yjxhkxz2rh-kmscon-9.0.0-unstable-2025-01-09/libexec
    localedir             : /nix/store/07krkyqas7h8ag10yk2f83yjxhkxz2rh-kmscon-9.0.0-unstable-2025-01-09/share/locale
    mandir                : /nix/store/07krkyqas7h8ag10yk2f83yjxhkxz2rh-kmscon-9.0.0-unstable-2025-01-09/share/man
    prefix                : /nix/store/07krkyqas7h8ag10yk2f83yjxhkxz2rh-kmscon-9.0.0-unstable-2025-01-09
    sbindir               : /nix/store/07krkyqas7h8ag10yk2f83yjxhkxz2rh-kmscon-9.0.0-unstable-2025-01-09/sbin
    wrap_mode             : nodownload

Found ninja-1.12.1 at /nix/store/82swvr3wb8yg6jbbn7figik7ipsm42hx-ninja-1.12.1/bin/ninja
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4
[1/87] Generating from 'uterm_drm3d_blend.vert'
[2/87] Generating src/shl_githead.c with a custom command
[3/87] Generating from 'uterm_input_fallback.xkb'
[4/87] Compiling C object src/genunifont.p/genunifont.c.o
[5/87] Generating from 'uterm_drm3d_blend.frag'
[6/87] Generating from 'uterm_drm3d_blit.vert'
[7/87] Generating from 'uterm_drm3d_blit.frag'
[8/87] Linking target src/genunifont
[9/87] Generating from 'uterm_drm3d_fill.vert'
[10/87] Generating from 'uterm_drm3d_fill.frag'
[11/87] Compiling C object src/libshl.a.p/meson-generated_.._shl_githead.c.o
[12/87] Compiling C object external/libext-htable.a.p/htable.c.o
[13/87] Compiling C object src/libshl.a.p/shl_gl_shader.c.o
[14/87] Compiling C object src/libshl.a.p/shl_log.c.o
[15/87] Compiling C object src/libshl.a.p/shl_gl_math.c.o
[16/87] Compiling C object src/libuterm.a.p/meson-generated_uterm_drm3d_blend.vert.bin.c.o
[17/87] Compiling C object src/libuterm.a.p/meson-generated_uterm_drm3d_blend.frag.bin.c.o
[18/87] Compiling C object src/libuterm.a.p/meson-generated_uterm_input_fallback.xkb.bin.c.o
[19/87] Compiling C object src/libuterm.a.p/meson-generated_uterm_drm3d_blit.vert.bin.c.o
[20/87] Compiling C object src/libuterm.a.p/meson-generated_uterm_drm3d_blit.frag.bin.c.o
[21/87] Compiling C object src/libuterm.a.p/meson-generated_uterm_drm3d_fill.vert.bin.c.o
[22/87] Compiling C object src/libuterm.a.p/meson-generated_uterm_drm3d_fill.frag.bin.c.o
[23/87] Generating src/unifont-bin with a custom command
Finished: 100%
[24/87] Compiling C object src/libuterm.a.p/uterm_monitor.c.o
[25/87] Compiling C object src/libuterm.a.p/uterm_video.c.o
[26/87] Compiling C object src/libuterm.a.p/uterm_vt.c.o
[27/87] Compiling C object src/libeloop.a.p/eloop.c.o
[28/87] Compiling C object src/libuterm.a.p/uterm_systemd.c.o
[29/87] Compiling C object src/libuterm.a.p/uterm_input.c.o
[30/87] Compiling C object src/libuterm.a.p/uterm_input_uxkb.c.o
[31/87] Compiling C object src/libuterm.a.p/uterm_fbdev_video.c.o
[32/87] Compiling C object src/libuterm.a.p/uterm_fbdev_render.c.o
[33/87] Compiling C object src/libuterm.a.p/uterm_drm2d_video.c.o
[34/87] Compiling C object src/libuterm.a.p/uterm_drm_shared.c.o
[35/87] Compiling C object src/libuterm.a.p/uterm_drm2d_render.c.o
[36/87] Generating from 'text_gltex_atlas.vert'
[37/87] Compiling C object src/libuterm.a.p/uterm_drm3d_video.c.o
[38/87] Generating from 'text_gltex_atlas.frag'
[39/87] Linking static target external/libext-htable.a
[40/87] Linking static target src/libshl.a
[41/87] Linking static target src/libeloop.a
[42/87] Compiling C object src/libuterm.a.p/uterm_drm3d_render.c.o
[43/87] Linking static target src/libuterm.a
[44/87] Compiling C object src/mod-pango.so.p/kmscon_mod_pango.c.o
[45/87] Compiling C object src/mod-bbulk.so.p/text_bbulk.c.o
[46/87] Compiling C object src/mod-pango.so.p/font_pango.c.o
../src/font_pango.c: In function 'kmscon_font_pango_render':
../src/font_pango.c:436:14: warning: 'glyph' may be used uninitialized [-Wmaybe-uninitialized]
  436 |         *out = glyph;
      |         ~~~~~^~~~~~~
../src/font_pango.c:429:30: note: 'glyph' was declared here
  429 |         struct kmscon_glyph *glyph;
      |                              ^~~~~
[47/87] Compiling C object src/libconf.a.p/conf.c.o
[48/87] Compiling C object src/mod-gltex.so.p/meson-generated_text_gltex_atlas.vert.bin.c.o
[49/87] Compiling C object src/mod-bbulk.so.p/kmscon_mod_bbulk.c.o
[50/87] Compiling C object src/mod-gltex.so.p/meson-generated_text_gltex_atlas.frag.bin.c.o
[51/87] Compiling C object src/mod-gltex.so.p/kmscon_mod_gltex.c.o
[52/87] Compiling C object src/mod-pixman.so.p/text_pixman.c.o
[53/87] Linking static target src/libconf.a
[54/87] Compiling C object src/mod-pixman.so.p/kmscon_mod_pixman.c.o
[55/87] Compiling C object src/mod-gltex.so.p/text_gltex.c.o
[56/87] Compiling C object src/kmscon.p/font.c.o
[57/87] Compiling C object src/kmscon.p/pty.c.o
[58/87] Compiling C object src/kmscon.p/font_8x16.c.o
[59/87] Compiling C object src/kmscon.p/text_bblit.c.o
[60/87] Compiling C object src/kmscon.p/text.c.o
[61/87] Compiling C object src/kmscon.p/kmscon_module.c.o
[62/87] Compiling C object src/kmscon.p/kmscon_seat.c.o
[63/87] Compiling C object src/kmscon.p/kmscon_main.c.o
[64/87] Compiling C object src/kmscon.p/kmscon_dummy.c.o
[65/87] Compiling C object src/kmscon.p/kmscon_terminal.c.o
[66/87] Compiling C object tests/test_output.p/test_output.c.o
[67/87] Compiling C object tests/test_vt.p/test_vt.c.o
[68/87] Compiling C object src/kmscon.p/kmscon_conf.c.o
[69/87] Compiling C object tests/test_key.p/test_key.c.o
[70/87] Compiling C object tests/test_input.p/test_input.c.o
[71/87] Linking target src/mod-bbulk.so
[72/87] Linking target src/mod-pango.so
[73/87] Linking target src/mod-gltex.so
[74/87] Linking target src/mod-pixman.so
[75/87] Compiling C object tests/test_shl.p/test_shl.c.o
[76/87] Linking target tests/test_output
[77/87] Linking target src/kmscon
[78/87] Linking target tests/test_vt
[79/87] Linking target tests/test_key
[80/87] Linking target tests/test_input
[81/87] Linking target tests/test_shl
[82/87] Generating docs/kmscon.1 with a custom command
I/O error : Attempt to load network entity: http://www.oasis-open.org/docbook/xml/4.2/docbookx.dtd
docs/kmscon.1.xml:3: warning: failed to load external entity "http://www.oasis-open.org/docbook/xml/4.2/docbookx.dtd"
          "http://www.oasis-open.org/docbook/xml/4.2/docbookx.dtd">
                                                                   ^
[83/87] Generating from 'font_unifont_data'
[84/87] Compiling C object src/mod-unifont.so.p/kmscon_mod_unifont.c.o
[85/87] Compiling C object src/mod-unifont.so.p/font_unifont.c.o
[86/87] Compiling C object src/mod-unifont.so.p/meson-generated_font_unifont_data.bin.c.o
FAILED: src/mod-unifont.so.p/meson-generated_font_unifont_data.bin.c.o
gcc -Isrc/mod-unifont.so.p -Isrc -I../src -Iexternal -I../external -I/nix/store/8mwjrpfgdqs6yap6x8gykm92x1p6wwk1-libtsm-4.0.2-unstable-2>
gcc: fatal error: Killed signal terminated program cc1
compilation terminated.
ninja: build stopped: subcommand failed.
```

### Additional context

The aim of the custom build is to use [Zellij](https://zellij.dev/) in kmscon.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.67, NixOS, 24.11 (Vicuna), 24.11.20241226.1dd8f51`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/home/pierre-yves/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@omasanori
@infinisil

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/399973
