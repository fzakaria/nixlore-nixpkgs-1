From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] pkg-config: remove requires-private patch
Date: Sun, 30 Mar 2025 13:18:57 +0000
Message-ID: <394607.patch.5f13bf568448@nixpkgs.nixlore.dev>
In-Reply-To: <394607@nixpkgs.nixlore.dev>
References: <394607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394607/commits/5f13bf56844880f9c36e61027a481ddbffcf4551
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/pk/pkg-config-unwrapped/package.nix |  8 +-------
 .../pkg-config-unwrapped/requires-private.patch | 17 -----------------
 pkgs/top-level/all-packages.nix                 |  8 --------
 3 files changed, 1 insertion(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/pk/pkg-config-unwrapped/requires-private.patch

diff --git a/pkgs/by-name/pk/pkg-config-unwrapped/package.nix b/pkgs/by-name/pk/pkg-config-unwrapped/package.nix
index bcd386b134b4..5114d79ff363 100644
--- a/pkgs/by-name/pk/pkg-config-unwrapped/package.nix
+++ b/pkgs/by-name/pk/pkg-config-unwrapped/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   libiconv,
-  vanilla ? false,
 }:
 
 stdenv.mkDerivation rec {
@@ -25,9 +24,7 @@ stdenv.mkDerivation rec {
   # Process Requires.private properly, see
   # http://bugs.freedesktop.org/show_bug.cgi?id=4738, migrated to
   # https://gitlab.freedesktop.org/pkg-config/pkg-config/issues/28
-  patches =
-    lib.optional (!vanilla) ./requires-private.patch
-    ++ lib.optional stdenv.hostPlatform.isCygwin ./2.36.3-not-win32.patch;
+  patches = lib.optional stdenv.hostPlatform.isCygwin ./2.36.3-not-win32.patch;
 
   # These three tests fail due to a (desired) behavior change from our ./requires-private.patch
   postPatch =
@@ -35,9 +32,6 @@ stdenv.mkDerivation rec {
     # necessary for FreeBSD code path in configure
     ''
       substituteInPlace ./config.guess ./glib/config.guess --replace-fail /usr/bin/uname uname
-    ''
-    + lib.optionalString (!vanilla) ''
-      rm -f check/check-requires-private check/check-gtk check/missing
     '';
 
   buildInputs = [ libiconv ];
diff --git a/pkgs/by-name/pk/pkg-config-unwrapped/requires-private.patch b/pkgs/by-name/pk/pkg-config-unwrapped/requires-private.patch
deleted file mode 100644
index d40aa9801379..000000000000
--- a/pkgs/by-name/pk/pkg-config-unwrapped/requires-private.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/main.c b/main.c
-index b61ca34..5a420c2 100644
---- a/main.c
-+++ b/main.c
-@@ -602,10 +602,10 @@ main (int argc, char **argv)
-   else
-     disable_private_libs();
- 
--  /* honor Requires.private if any Cflags are requested or any static
-+  /* honor Requires.private if any any static
-    * libs are requested */
- 
--  if (pkg_flags & CFLAGS_ANY || want_requires_private || want_exists ||
-+  if (want_requires_private ||
-       (want_static_lib_list && (pkg_flags & LIBS_ANY)))
-     enable_requires_private();
- 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 64c8f938a362..e67a6e23f2d2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8671,14 +8671,6 @@ with pkgs;
     pkg-config = pkg-config-unwrapped;
   };
 
-  pkg-configUpstream = lowPrio (
-    pkg-config.override (old: {
-      pkg-config = old.pkg-config.override {
-        vanilla = true;
-      };
-    })
-  );
-
   pnpm-lock-export = callPackage ../development/web/pnpm-lock-export { };
 
   portableService = callPackage ../build-support/portable-service { };
