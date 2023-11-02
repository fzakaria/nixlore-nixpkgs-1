From: "Gustavo Coutinho de Souza" <dev@onemoresuza.mailer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/27] hare: patch tzdata's hardcoded paths
Date: Thu, 02 Nov 2023 01:40:25 +0000
Message-ID: <264922.patch.9dd26c215612@nixpkgs.nixlore.dev>
In-Reply-To: <264922@nixpkgs.nixlore.dev>
References: <264922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264922/commits/9dd26c215612c5b96697481bc406ae340641b12b
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hare relies on tzdata's leap-seconds.list for timekeeping[1][2], however, its
paths are for the FHS. This pull request patches them to be compliant
with the nix.

[1]: https://lists.sr.ht/~sircmpwn/hare-distributions/%3CCKB9HRGYXORK.A6V2HBE01VD5%40taiga%3E
[2]: https://harelang.org/distributions/
---
 .../compilers/hare/hare/default.nix           | 32 +++++++++++-------
 .../compilers/hare/hare/tzdata.patch          | 33 +++++++++++++++++++
 2 files changed, 54 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/development/compilers/hare/hare/tzdata.patch

diff --git a/pkgs/development/compilers/hare/hare/default.nix b/pkgs/development/compilers/hare/hare/default.nix
index 40f17993a0d6..eacd48745182 100644
--- a/pkgs/development/compilers/hare/hare/default.nix
+++ b/pkgs/development/compilers/hare/hare/default.nix
@@ -7,6 +7,7 @@
 , qbe
 , scdoc
 , substituteAll
+, tzdata
 }:
 
 let
@@ -39,6 +40,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  patches = [
+    # Replace the hardcoded path of `/usr/share/zoneinfo` to the tzdata.out drv
+    (substituteAll {
+      src = ./tzdata.patch;
+      inherit tzdata;
+    })
+  ];
+
   configurePhase =
     let
       # https://harelang.org/platforms/
@@ -57,15 +66,16 @@ stdenv.mkDerivation (finalAttrs: {
         inherit arch platform hareflags;
       };
     in
-      ''
-        runHook preConfigure
+    ''
+      runHook preConfigure
+
+      export HARECACHE="$(mktemp -d)"
+      export BINOUT="$(mktemp -d)"
 
-        export HARECACHE="$NIX_BUILD_TOP/.harecache"
-        export BINOUT="$NIX_BUILD_TOP/.bin"
-        cat ${config-file} > config.mk
+      cat ${config-file} > config.mk
 
-        runHook postConfigure
-      '';
+      runHook postConfigure
+    '';
 
   makeFlags = [
     "PREFIX=${placeholder "out"}"
@@ -81,9 +91,9 @@ stdenv.mkDerivation (finalAttrs: {
         qbe
       ];
     in
-      ''
-        wrapProgram $out/bin/hare --prefix PATH : ${binPath}
-      '';
+    ''
+      wrapProgram $out/bin/hare --prefix PATH : ${binPath}
+    '';
 
   setupHook = ./setup-hook.sh;
 
@@ -92,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     description =
       "A systems programming language designed to be simple, stable, and robust";
     license = lib.licenses.gpl3Only;
-    maintainers = [ lib.maintainers.AndersonTorres ];
+    maintainers = with lib.maintainers; [ AndersonTorres onemoresuza ];
     inherit (harec.meta) platforms badPlatforms;
   };
 })
diff --git a/pkgs/development/compilers/hare/hare/tzdata.patch b/pkgs/development/compilers/hare/hare/tzdata.patch
new file mode 100644
index 000000000000..362de2c77e60
--- /dev/null
+++ b/pkgs/development/compilers/hare/hare/tzdata.patch
@@ -0,0 +1,33 @@
+diff --git a/time/chrono/+freebsd.ha b/time/chrono/+freebsd.ha
+index cdafe82f..191a69e9 100644
+--- a/time/chrono/+freebsd.ha
++++ b/time/chrono/+freebsd.ha
+@@ -2,4 +2,4 @@
+ // (c) 2022 Sebastian <sebastian@sebsite.pw>
+ 
+ def LOCALTIME_PATH: str = "/etc/localtime";
+-def ZONEINFO_PREFIX: str = "/usr/share/zoneinfo/";
++def ZONEINFO_PREFIX: str = "@tzdata@/share/zoneinfo/";
+diff --git a/time/chrono/+linux.ha b/time/chrono/+linux.ha
+index cdafe82f..191a69e9 100644
+--- a/time/chrono/+linux.ha
++++ b/time/chrono/+linux.ha
+@@ -2,4 +2,4 @@
+ // (c) 2022 Sebastian <sebastian@sebsite.pw>
+ 
+ def LOCALTIME_PATH: str = "/etc/localtime";
+-def ZONEINFO_PREFIX: str = "/usr/share/zoneinfo/";
++def ZONEINFO_PREFIX: str = "@tzdata@/share/zoneinfo/";
+diff --git a/time/chrono/leapsec.ha b/time/chrono/leapsec.ha
+index 8d9686ae..6130ae88 100644
+--- a/time/chrono/leapsec.ha
++++ b/time/chrono/leapsec.ha
+@@ -37,7 +37,7 @@ export def SECS_1900_1970: i64 = 2208988800;
+ 
+ // The filepath of the system's "leap-seconds.list" file, which contains UTC/TAI
+ // leap second data.
+-export def UTC_LEAPSECS_FILE: str = "/usr/share/zoneinfo/leap-seconds.list";
++export def UTC_LEAPSECS_FILE: str = "@tzdata@/share/zoneinfo/leap-seconds.list";
+ 
+ // UTC/TAI leap second data; UTC timestamps and their offsets from TAI.
+ // Sourced from [[UTC_LEAPSECS_FILE]].
