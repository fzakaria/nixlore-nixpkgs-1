From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mydumper: 0.18.1-1 -> 0.19.1-3
Date: Mon, 28 Apr 2025 21:25:48 +0000
Message-ID: <400153.c2836736113@nixpkgs.nixlore.dev>
In-Reply-To: <400153@nixpkgs.nixlore.dev>
References: <400153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400153#issuecomment-2836736113
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found error:
```
./result/bin/mydumper --compress --outputdir /tmp/sql
```
```
** (mydumper:15168): ERROR **: 00:18:58.968: gzip command not found on any static location, use --exec-per-thread for non default locations
[1]    15168 trace trap (core dumped)  ./result/bin/mydumper --compress --outputdir /tmp/sql
```

This patch not working:
```
diff --git a/pkgs/by-name/my/mydumper/package.nix b/pkgs/by-name/my/mydumper/package.nix
index 908e4efa3d2a..bc229aa88f83 100644
--- a/pkgs/by-name/my/mydumper/package.nix
+++ b/pkgs/by-name/my/mydumper/package.nix
@@ -12,6 +12,7 @@
   libsysprof-capture,
   libmysqlclient,
   libressl,
+  gzip,
   zlib,
   zstd,
   libselinux,
@@ -59,6 +60,7 @@ stdenv.mkDerivation rec {
       libmysqlclient
       libressl
       libsysprof-capture
+      gzip
       zlib
       zstd
     ]
@@ -86,6 +88,10 @@ stdenv.mkDerivation rec {
     # as of mydumper v0.14.5-1, mydumper tries to install its config to /etc
     substituteInPlace CMakeLists.txt\
       --replace-fail "/etc" "$out/etc"
+
+    substituteInPlace src/common.c\
+      --replace-fail '"/usr/bin/gzip", "/bin/gzip"' '"gzip"' \
+      --replace-fail '"/usr/bin/zstd", "/bin/zstd"' '"zstd"'
   '';
```

@davidducos perhaps add a parameter to allow specifying the full path to gzip and zstd when building a package?
