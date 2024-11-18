From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] dotnet: november 2024 upgrades and infrastructure changes
Date: Mon, 18 Nov 2024 22:10:09 +0000
Message-ID: <355753.r2443835651@nixpkgs.nixlore.dev>
In-Reply-To: <355753@nixpkgs.nixlore.dev>
References: <355753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355753#pullrequestreview-2443835651
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Considering we've already confirmed that the `cavalier` failure is caused by `cava` (which doesn't use .NET), I think we can proceed with this.

`cava` build logs
```
error: builder for '/nix/store/g0mjcanixacvsvn7zqlm4x9fvl30q0i9-cava-0.10.2.drv' failed with exit code 1;
       last 23 log lines:
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/7n3i4i7mf29fwap22m4srqy73c8vv55n-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: autoreconfPhase
       > autoreconf: export WARNINGS=
       > autoreconf: Entering directory '.'
       > autoreconf: configure.ac: not using Gettext
       > autoreconf: running: aclocal --force -I m4
       > aclocal: warning: couldn't open directory 'm4': No such file or directory
       > configure.ac:306: error: _AX_CHECK_GL_MANUAL_LIBS_GENERIC: argument must not be empty
       > lib/m4sugar/m4sh.m4:690: _AS_IF_ELSE is expanded from...
       > lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
       > /nix/store/fvdsb9i4vb8ca77s8lh60cil33m36dmk-autoconf-archive-2024.10.16/share/aclocal/ax_check_gl.m4:187: _AX_CHECK_GL_MANUAL_LIBS_GENERIC is expanded from...
       > lib/m4sugar/m4sh.m4:595: AS_CASE is expanded from...
       > /nix/store/fvdsb9i4vb8ca77s8lh60cil33m36dmk-autoconf-archive-2024.10.16/share/aclocal/ax_check_gl.m4:253: AX_CHECK_GL is expanded from...
       > lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
       > lib/m4sugar/m4sh.m4:697: AS_IF is expanded from...
       > configure.ac:306: the top level
       > autom4te: error: /nix/store/ab13djpkv4pyii8lvz4106bimy62db59-gnum4-1.4.19/bin/m4 failed with exit status: 1
       > aclocal: error: /nix/store/wky99hgy2w2nb3a6hzgk96yqdbi95zsj-autoconf-2.72/bin/autom4te failed with exit status: 1
       > autoreconf: error: aclocal failed with exit status: 1
       For full logs, run 'nix log /nix/store/g0mjcanixacvsvn7zqlm4x9fvl30q0i9-cava-0.10.2.drv'.
error: 1 dependencies of derivation '/nix/store/1fv8pya4r4n8khk5s03bwg641ck54f39-cavalier-2024.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f5n6amln3psrfyc9zw9amx3f0zv9ljbr-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1nzw2k4kklivg8mj8yygafcv9abvffnl-review-shell.drv' failed to build
```

Reviewed-by: GGG-KILLER <GGG-KILLER@users.noreply.github.com>
