From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: 2.78.1 -> 2.78.3
Date: Sun, 10 Dec 2023 10:59:42 +0000
Message-ID: <273187.c1848930247@nixpkgs.nixlore.dev>
In-Reply-To: <273187@nixpkgs.nixlore.dev>
References: <273187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273187#issuecomment-1848930247
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail locally for me (and also ofborg)
```
115/341 glib:glib+core+no-valgrind+pkg-config / glib-2.0-pkg-config                     FAIL             0.10s   exit status 1
>>> MALLOC_CHECK_=2 G_ENABLE_DIAGNOSTIC=1 G_DEBUG=gc-friendly PKG_CONFIG_PATH=/build/glib-2.78.3/build/meson-private MALLOC_PERTURB_=29 /nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/bash -xe -c 'pkg-config --validate glib-2.0
test "$(pkg-config --modversion glib-2.0)" = "2.78.3"
test "$(pkg-config --variable=prefix glib-2.0)" = "/nix/store/kc7kcg1kflyj5pb3mvmhwh4jklp6ri9b-glib-2.78.3"
test "$(pkg-config --variable=datadir glib-2.0)" = "/nix/store/kc7kcg1kflyj5pb3mvmhwh4jklp6ri9b-glib-2.78.3/share"
test "$(pkg-config --variable=gobject_query glib-2.0)" = "/nix/store/sbi7w21zdzsmb0hsd09fdl2lfimv1y8v-glib-2.78.3-bin/bin/gobject-query"
test "$(pkg-config --variable=glib_mkenums glib-2.0)" = "/nix/store/sbi7w21zdzsmb0hsd09fdl2lfimv1y8v-glib-2.78.3-bin/bin/glib-mkenums"
test "$(pkg-config --variable=glib_valgrind_suppressions glib-2.0)" = "/nix/store/kc7kcg1kflyj5pb3mvmhwh4jklp6ri9b-glib-2.78.3/share/glib-2.0/valgrind/glib.supp"'

285/341 glib:gio+no-valgrind+pkg-config / gio-2.0-pkg-config                            FAIL             0.10s   exit status 1
>>> MALLOC_CHECK_=2 MALLOC_PERTURB_=91 G_ENABLE_DIAGNOSTIC=1 G_DEBUG=gc-friendly PKG_CONFIG_PATH=/build/glib-2.78.3/build/meson-private /nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/bash -xe -c 'pkg-config --validate gio-2.0
test "$(pkg-config --modversion gio-2.0)" = "2.78.3"
test "$(pkg-config --variable=prefix gio-2.0)" = "/nix/store/kc7kcg1kflyj5pb3mvmhwh4jklp6ri9b-glib-2.78.3"
test "$(pkg-config --variable=datadir gio-2.0)" = "/nix/store/kc7kcg1kflyj5pb3mvmhwh4jklp6ri9b-glib-2.78.3/share"
test "$(pkg-config --variable=schemasdir gio-2.0)" = "/nix/store/kc7kcg1kflyj5pb3mvmhwh4jklp6ri9b-glib-2.78.3/share/glib-2.0/schemas"
test "$(pkg-config --variable=giomoduledir gio-2.0)" = "/nix/store/kc7kcg1kflyj5pb3mvmhwh4jklp6ri9b-glib-2.78.3/lib/gio/modules"
test "$(pkg-config --variable=gio gio-2.0)" = "/nix/store/sbi7w21zdzsmb0hsd09fdl2lfimv1y8v-glib-2.78.3-bin/bin/gio"
test "$(pkg-config --variable=glib_compile_resources gio-2.0)" = "/nix/store/sbi7w21zdzsmb0hsd09fdl2lfimv1y8v-glib-2.78.3-bin/bin/glib-compile-resources"
test "$(pkg-config --variable=gdbus gio-2.0)" = "/nix/store/sbi7w21zdzsmb0hsd09fdl2lfimv1y8v-glib-2.78.3-bin/bin/gdbus"
test "$(pkg-config --variable=gdbus_codegen gio-2.0)" = "/nix/store/sbi7w21zdzsmb0hsd09fdl2lfimv1y8v-glib-2.78.3-bin/bin/gdbus-codegen"
test "$(pkg-config --variable=gresource gio-2.0)" = "/nix/store/sbi7w21zdzsmb0hsd09fdl2lfimv1y8v-glib-2.78.3-bin/bin/gresource"
test "$(pkg-config --variable=gsettings gio-2.0)" = "/nix/store/sbi7w21zdzsmb0hsd09fdl2lfimv1y8v-glib-2.78.3-bin/bin/gsettings"
test "$(pkg-config --variable=gio_querymodules gio-2.0)" = "/nix/store/sbi7w21zdzsmb0hsd09fdl2lfimv1y8v-glib-2.78.3-bin/bin/gio-querymodules"
test "$(pkg-config --variable=glib_compile_schemas gio-2.0)" = "/nix/store/sbi7w21zdzsmb0hsd09fdl2lfimv1y8v-glib-2.78.3-bin/bin/glib-compile-schemas"'
```
