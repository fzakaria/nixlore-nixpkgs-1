From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mydumper: 0.18.1-1 -> 0.19.1-3
Date: Tue, 29 Apr 2025 04:59:12 +0000
Message-ID: <400153.c2837454260@nixpkgs.nixlore.dev>
In-Reply-To: <400153@nixpkgs.nixlore.dev>
References: <400153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400153#issuecomment-2837454260
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix:
```diff
diff --git a/pkgs/by-name/my/mydumper/fix_char_limits.patch b/pkgs/by-name/my/mydumper/fix_char_limits.patch
new file mode 100644
index 000000000000..86da8b37088b
--- /dev/null
+++ b/pkgs/by-name/my/mydumper/fix_char_limits.patch
@@ -0,0 +1,30 @@
+diff --git a/src/common.c b/src/common.c
+index 3eb7919..bbf9b8c 100644
+--- a/src/common.c
++++ b/src/common.c
+@@ -45,8 +45,8 @@ const char *const_zstd_cmd[][3] = { {"/usr/bin/zstd", "-c", NULL},
+ */
+
+
+-gchar zstd_paths[2][15] = { "/usr/bin/zstd", "/bin/zstd" };
+-gchar gzip_paths[2][15] = { "/usr/bin/gzip", "/bin/gzip" };
++gchar zstd_paths[2][80] = { "/usr/bin/zstd", "/bin/zstd" };
++gchar gzip_paths[2][80] = { "/usr/bin/gzip", "/bin/gzip" };
+
+ /*
+ gchar * zstd_paths_2[4];
+diff --git a/src/common.h b/src/common.h
+index f3211a5..818dd87 100644
+--- a/src/common.h
++++ b/src/common.h
+@@ -49,8 +49,8 @@
+ #define GZIP_EXTENSION ".gz"
+
+ extern GList *ignore_errors_list;
+-extern gchar zstd_paths[2][15];
+-extern gchar gzip_paths[2][15];
++extern gchar zstd_paths[2][80];
++extern gchar gzip_paths[2][80];
+ extern gchar **zstd_cmd;
+ extern gchar **gzip_cmd;
+ extern const gchar *start_replica;
diff --git a/pkgs/by-name/my/mydumper/package.nix b/pkgs/by-name/my/mydumper/package.nix
index 68e8fda87c6f..31268234b57e 100644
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
@@ -24,13 +25,13 @@

 stdenv.mkDerivation rec {
   pname = "mydumper";
-  version = "0.18.1-1";
+  version = "0.19.1-1";

   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-7CnNcaZ2jLlLx211DA5Zk3uf724yCMpt/0zgjvZl3fM=";
+    hash = "sha256-rEUhOpGxXrFcqWe/IL0s4lg7hkUTX4y3AlvHHEIzDVs=";
     # as of mydumper v0.16.5-1, mydumper extracted its docs into a submodule
     fetchSubmodules = true;
   };
@@ -59,6 +60,7 @@ stdenv.mkDerivation rec {
       libmysqlclient
       libressl
       libsysprof-capture
+      gzip
       zlib
       zstd
     ]
@@ -82,10 +84,18 @@ stdenv.mkDerivation rec {
       "-Wno-error=maybe-uninitialized"
   );

+  patches = [
+    ./fix_char_limits.patch
+  ];
+
   postPatch = ''
     # as of mydumper v0.14.5-1, mydumper tries to install its config to /etc
     substituteInPlace CMakeLists.txt\
       --replace-fail "/etc" "$out/etc"
+
+    substituteInPlace src/common.c\
+      --replace-fail '"/usr/bin/gzip", "/bin/gzip"' '"${gzip}/bin/gzip"'\
+      --replace-fail '"/usr/bin/zstd", "/bin/zstd"' '"${zstd}/bin/zstd"'
   '';

   # copy man files & docs over

```
@ryantm
