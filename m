From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Mon, 24 Jun 2024 15:10:47 +0000
Message-ID: <294504.c2186810380@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2186810380
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following patch based on #322025 avoids these references in the output. That is, it removes references from CONFIGURE_ARGS and does not record VAL_{CC,CPPFLAGS,…}.
```diff
diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 2bc8e922205a..01a75227f245 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -7,6 +7,8 @@ let
       , pkg-config, libxml2, tzdata, libkrb5, substituteAll, darwin
       , linux-pam
       , removeReferencesTo
+      , writeScript
+      , nukeReferences
 
       # This is important to obtain a version of `libpq` that does not depend on systemd.
       , systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd && !stdenv.hostPlatform.isStatic
@@ -108,6 +110,7 @@ let
       makeWrapper
       pkg-config
       removeReferencesTo
+      nukeReferences
     ]
       ++ lib.optionals jitSupport [ llvmPackages.llvm.dev ];
 
@@ -175,6 +178,31 @@ let
       substituteInPlace "src/Makefile.global.in" --subst-var out
       # Hardcode the path to pgxs so pg_config returns the path in $dev
       substituteInPlace "src/common/config_info.c" --subst-var dev
+
+      # Do not record CC and related build information. See code reference:
+      # https://git.postgresql.org/gitweb/?p=postgresql.git;a=blob;f=src/common/Makefile;h=3d83299432b948b08e18f8371d514ba70c026845;hb=HEAD#l34
+      substituteInPlace src/common/Makefile \
+        --replace-fail \
+        "override CPPFLAGS += -DVAL_" \
+        "# override CPPFLAGS += -DVAL_"
+
+      # Record arguments without store references.
+      substituteInPlace configure \
+        --replace-fail \
+        '#define CONFIGURE_ARGS "$ac_configure_args"' \
+        '#define CONFIGURE_ARGS "$fakeConfigureArgs"'
+      # PostgreSQL compares configure script timestamps.
+      touch -r configure.${if atLeast "14" then "ac" else "in"} configure
+    '';
+
+    # Avoid implicit references in the recorded configure arguments.
+    configureScript = writeScript "postgresql-configure-wrapper" ''
+      printf %s "''${*@Q}" >fake-configure-args
+      nuke-refs fake-configure-args
+      fakeConfigureArgs=$(<fake-configure-args)
+      rm fake-configure-args
+      export fakeConfigureArgs
+      exec ./configure "$@"
     '';
 
     postInstall =
```
This is seems to be a supported behavior, see
- https://git.postgresql.org/gitweb/?p=postgresql.git;a=blob;f=src/common/config_info.c;h=89c1ccb7f6273ddbba5f40c9dbb73c577ee8d3fd;hb=HEAD#l134
- https://git.postgresql.org/gitweb/?p=postgresql.git;a=blob;f=src/tools/msvc/Solution.pm;h=711fae853f83a802c0be8786c407a9753a36aef4;hb=b78fa8547d02fc72ace679fb4d5289dccdbfc781#l216
- Also https://git.postgresql.org/gitweb/?p=postgresql.git;a=blob;f=meson.build;h=6804f941be870c760d56860f0035dfaf5ff56a85;hb=b78fa8547d02fc72ace679fb4d5289dccdbfc781#l154
